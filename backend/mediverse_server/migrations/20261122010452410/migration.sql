BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "medical_finding" ADD COLUMN "organPart" text;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "patient_profile" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "ownerId" text NOT NULL,
    "heightCm" double precision,
    "weightKg" double precision,
    "bloodGroup" text,
    "conditions" text,
    "allergies" text,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "patient_profile_patient_idx" ON "patient_profile" USING btree ("patientId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "patient_profile"
    ADD CONSTRAINT "patient_profile_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "patient"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR mediverse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('mediverse', '20261122010452410', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261122010452410', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();


COMMIT;
