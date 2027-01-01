BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user" (
    "id" bigserial PRIMARY KEY,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL,
    "passwordSalt" text NOT NULL,
    "role" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_user_email_idx" ON "app_user" USING btree ("email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "auth_session_token" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "token" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "auth_session_token_idx" ON "auth_session_token" USING btree ("token");
CREATE INDEX "auth_session_user_idx" ON "auth_session_token" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "canned_reply" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "category" text NOT NULL,
    "body" text NOT NULL,
    "authorName" text NOT NULL,
    "usageCount" bigint NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "support_queue" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "slug" text NOT NULL,
    "description" text NOT NULL,
    "slaFirstResponseMinutes" bigint NOT NULL,
    "slaResolutionMinutes" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "support_queue_slug_idx" ON "support_queue" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "support_ticket" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "subject" text NOT NULL,
    "description" text NOT NULL,
    "priority" text NOT NULL,
    "status" text NOT NULL,
    "queueId" bigint NOT NULL,
    "customerId" bigint NOT NULL,
    "customerName" text NOT NULL,
    "assignedAgentId" bigint,
    "assignedAgentName" text,
    "tags" text NOT NULL,
    "firstResponseAt" timestamp without time zone,
    "slaDueAt" timestamp without time zone NOT NULL,
    "resolvedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "support_ticket_code_idx" ON "support_ticket" USING btree ("code");
CREATE INDEX "support_ticket_queue_idx" ON "support_ticket" USING btree ("queueId");
CREATE INDEX "support_ticket_customer_idx" ON "support_ticket" USING btree ("customerId");
CREATE INDEX "support_ticket_status_idx" ON "support_ticket" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ticket_message" (
    "id" bigserial PRIMARY KEY,
    "ticketId" bigint NOT NULL,
    "authorId" bigint NOT NULL,
    "authorName" text NOT NULL,
    "authorRole" text NOT NULL,
    "body" text NOT NULL,
    "isInternal" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "ticket_message_ticket_idx" ON "ticket_message" USING btree ("ticketId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "auth_session_token"
    ADD CONSTRAINT "auth_session_token_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "support_ticket"
    ADD CONSTRAINT "support_ticket_fk_0"
    FOREIGN KEY("queueId")
    REFERENCES "support_queue"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "support_ticket"
    ADD CONSTRAINT "support_ticket_fk_1"
    FOREIGN KEY("customerId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ticket_message"
    ADD CONSTRAINT "ticket_message_fk_0"
    FOREIGN KEY("ticketId")
    REFERENCES "support_ticket"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR relaydesk
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('relaydesk', '20270101092640734', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20270101092640734', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
