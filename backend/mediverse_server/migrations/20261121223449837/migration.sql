BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "clinical_observation" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "observedAt" timestamp without time zone NOT NULL,
    "category" text,
    "codeSystem" text NOT NULL,
    "code" text NOT NULL,
    "description" text NOT NULL,
    "valueNumeric" double precision,
    "valueText" text NOT NULL,
    "unit" text,
    "encounterId" text,
    "encounterClass" text,
    "encounterDescription" text,
    "source" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "clinical_observation_unique_idx" ON "clinical_observation" USING btree ("patientId", "observedAt", "code");
CREATE INDEX "clinical_observation_patient_code_idx" ON "clinical_observation" USING btree ("patientId", "code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "medical_finding" (
    "id" bigserial PRIMARY KEY,
    "reportId" bigint NOT NULL,
    "findingKey" text NOT NULL,
    "category" text NOT NULL,
    "organ" text,
    "findingCode" text NOT NULL,
    "diagnosticStatus" text NOT NULL,
    "laterality" text,
    "siteDescription" text,
    "reportedGrade" text,
    "reportedStage" text,
    "measurementName" text,
    "valueNumeric" double precision,
    "valueText" text,
    "unit" text,
    "referenceRange" text,
    "method" text,
    "evidenceQuote" text NOT NULL,
    "evidencePage" bigint,
    "quoteVerified" boolean NOT NULL,
    "reviewStatus" text NOT NULL,
    "editedFields" json,
    "warnings" json
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "medical_report" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "ownerId" text NOT NULL,
    "fixtureKey" text,
    "title" text NOT NULL,
    "reportType" text NOT NULL,
    "reportDate" timestamp without time zone,
    "reportDateStatus" text NOT NULL,
    "uploadedAt" timestamp without time zone NOT NULL,
    "storagePath" text,
    "mimeType" text,
    "fileSizeBytes" bigint,
    "sha256" text,
    "processingStatus" text NOT NULL,
    "source" text NOT NULL,
    "extractionAdapter" text,
    "extractionVersion" text,
    "sourceText" text,
    "isSynthetic" boolean NOT NULL
);

-- Indexes
CREATE INDEX "medical_report_owner_date_idx" ON "medical_report" USING btree ("ownerId", "reportDate");
CREATE UNIQUE INDEX "medical_report_fixture_idx" ON "medical_report" USING btree ("patientId", "fixtureKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "patient" (
    "id" bigserial PRIMARY KEY,
    "ownerId" text NOT NULL,
    "syntheaId" text,
    "displayName" text NOT NULL,
    "birthDate" timestamp without time zone,
    "deathDate" timestamp without time zone,
    "gender" text,
    "city" text,
    "state" text,
    "dataSource" text NOT NULL,
    "isSynthetic" boolean NOT NULL,
    "importedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "patient_synthea_id_idx" ON "patient" USING btree ("syntheaId");
CREATE INDEX "patient_owner_idx" ON "patient" USING btree ("ownerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "patient_condition" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "startDate" timestamp without time zone NOT NULL,
    "stopDate" timestamp without time zone,
    "codeSystem" text NOT NULL,
    "code" text NOT NULL,
    "description" text NOT NULL,
    "encounterId" text,
    "source" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "patient_condition_unique_idx" ON "patient_condition" USING btree ("patientId", "startDate", "code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "visualization_state" (
    "id" bigserial PRIMARY KEY,
    "reportId" bigint NOT NULL,
    "patientId" bigint NOT NULL,
    "sceneId" text NOT NULL,
    "schemaVersion" text NOT NULL,
    "organ" text,
    "parametersJson" text NOT NULL,
    "evidenceFindingIds" json NOT NULL,
    "labels" json NOT NULL,
    "warnings" json NOT NULL,
    "illustrative" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "visualization_state_report_idx" ON "visualization_state" USING btree ("reportId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "clinical_observation"
    ADD CONSTRAINT "clinical_observation_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "patient"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "medical_finding"
    ADD CONSTRAINT "medical_finding_fk_0"
    FOREIGN KEY("reportId")
    REFERENCES "medical_report"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "medical_report"
    ADD CONSTRAINT "medical_report_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "patient"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "patient_condition"
    ADD CONSTRAINT "patient_condition_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "patient"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "visualization_state"
    ADD CONSTRAINT "visualization_state_fk_0"
    FOREIGN KEY("reportId")
    REFERENCES "medical_report"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR mediverse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('mediverse', '20261121223449837', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261121223449837', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();


COMMIT;
