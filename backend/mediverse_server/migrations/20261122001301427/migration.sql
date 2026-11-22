BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "guidance_message" (
    "id" bigserial PRIMARY KEY,
    "ownerId" text NOT NULL,
    "reportId" bigint NOT NULL,
    "role" text NOT NULL,
    "text" text NOT NULL,
    "findingKeys" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "guidance_message_owner_report_idx" ON "guidance_message" USING btree ("ownerId", "reportId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "medical_report" ADD COLUMN "consentVersion" text;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "guidance_message"
    ADD CONSTRAINT "guidance_message_fk_0"
    FOREIGN KEY("reportId")
    REFERENCES "medical_report"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR mediverse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('mediverse', '20261122001301427', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261122001301427', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();


COMMIT;
