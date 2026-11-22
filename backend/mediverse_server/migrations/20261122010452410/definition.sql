BEGIN;

--
-- Class ClinicalObservation as table clinical_observation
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
-- Class GuidanceMessage as table guidance_message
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
-- Class MedicalFinding as table medical_finding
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
    "organPart" text,
    "quoteVerified" boolean NOT NULL,
    "reviewStatus" text NOT NULL,
    "editedFields" json,
    "warnings" json
);

--
-- Class MedicalReport as table medical_report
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
    "isSynthetic" boolean NOT NULL,
    "consentVersion" text
);

-- Indexes
CREATE INDEX "medical_report_owner_date_idx" ON "medical_report" USING btree ("ownerId", "reportDate");
CREATE UNIQUE INDEX "medical_report_fixture_idx" ON "medical_report" USING btree ("patientId", "fixtureKey");

--
-- Class Patient as table patient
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
-- Class PatientCondition as table patient_condition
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
-- Class PatientProfile as table patient_profile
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
-- Class VisualizationState as table visualization_state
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
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "clinical_observation" table
--
ALTER TABLE ONLY "clinical_observation"
    ADD CONSTRAINT "clinical_observation_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "patient"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "guidance_message" table
--
ALTER TABLE ONLY "guidance_message"
    ADD CONSTRAINT "guidance_message_fk_0"
    FOREIGN KEY("reportId")
    REFERENCES "medical_report"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "medical_finding" table
--
ALTER TABLE ONLY "medical_finding"
    ADD CONSTRAINT "medical_finding_fk_0"
    FOREIGN KEY("reportId")
    REFERENCES "medical_report"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "medical_report" table
--
ALTER TABLE ONLY "medical_report"
    ADD CONSTRAINT "medical_report_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "patient"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "patient_condition" table
--
ALTER TABLE ONLY "patient_condition"
    ADD CONSTRAINT "patient_condition_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "patient"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "patient_profile" table
--
ALTER TABLE ONLY "patient_profile"
    ADD CONSTRAINT "patient_profile_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "patient"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "visualization_state" table
--
ALTER TABLE ONLY "visualization_state"
    ADD CONSTRAINT "visualization_state_fk_0"
    FOREIGN KEY("reportId")
    REFERENCES "medical_report"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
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
