#!/usr/bin/env python3
"""Render each synthetic fixture's `text` into a minimal one-page PDF.

    python3 -I fixtures/reports/make_fixture_pdfs.py fixtures/reports

The mock extraction adapter recognizes these PDFs by SHA-256, so uploading
one through the app exercises the real upload -> validate -> review path
without an AI key. Output is deterministic (no timestamps).
"""

import glob
import json
import os
import sys


def esc(s: str) -> str:
    return s.replace("\\", "\\\\").replace("(", "\\(").replace(")", "\\)")


def wrap(line: str, width: int = 90):
    words, cur = line.split(" "), ""
    for w in words:
        if len(cur) + len(w) + 1 > width:
            yield cur
            cur = w
        else:
            cur = f"{cur} {w}".strip()
    yield cur


def make_pdf(text: str) -> bytes:
    lines = [l2 for l in text.split("\n") for l2 in wrap(l)]
    ops = ["BT", "/F1 10 Tf", "14 TL", "50 790 Td"]
    for l in lines:
        ops.append(f"({esc(l)}) Tj T*")
    ops.append("ET")
    stream = "\n".join(ops).encode("latin-1", "replace")
    objs = [
        b"<< /Type /Catalog /Pages 2 0 R >>",
        b"<< /Type /Pages /Kids [3 0 R] /Count 1 >>",
        b"<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] "
        b"/Resources << /Font << /F1 4 0 R >> >> /Contents 5 0 R >>",
        b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>",
        b"<< /Length %d >>\nstream\n" % len(stream) + stream + b"\nendstream",
    ]
    out = bytearray(b"%PDF-1.4\n")
    offsets = []
    for i, o in enumerate(objs, 1):
        offsets.append(len(out))
        out += b"%d 0 obj\n" % i + o + b"\nendobj\n"
    xref = len(out)
    out += b"xref\n0 %d\n0000000000 65535 f \n" % (len(objs) + 1)
    for off in offsets:
        out += b"%010d 00000 n \n" % off
    out += b"trailer\n<< /Size %d /Root 1 0 R >>\nstartxref\n%d\n%%%%EOF\n" % (len(objs) + 1, xref)
    return bytes(out)


def main(d: str) -> None:
    for path in sorted(glob.glob(os.path.join(d, "*.json"))):
        fx = json.load(open(path))
        pdf = path[:-5] + ".pdf"
        with open(pdf, "wb") as f:
            f.write(make_pdf(fx["text"]))
        print("wrote", pdf)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(__file__))
