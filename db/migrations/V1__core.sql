-- V1: Phase 1 core tables + starter categories. Never edit this file once applied; add a new V#__ file instead.

CREATE TABLE users (
    id            BIGSERIAL PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(255) NOT NULL UNIQUE,            -- app lowercases email before saving
    password_hash VARCHAR(255) NOT NULL,
    role          VARCHAR(20)  NOT NULL DEFAULT 'customer'
                  CHECK (role IN ('customer', 'agent', 'admin')),
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE categories (
    id         BIGSERIAL PRIMARY KEY,
    name       VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE tickets (
    id          BIGSERIAL PRIMARY KEY,
    subject     VARCHAR(150) NOT NULL,
    description TEXT         NOT NULL,
    status      VARCHAR(20)  NOT NULL DEFAULT 'open'
                CHECK (status IN ('open', 'in_progress', 'resolved', 'closed')),
    priority    VARCHAR(10)  NOT NULL DEFAULT 'medium'
                CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
    category_id BIGINT       NOT NULL REFERENCES categories (id),
    customer_id BIGINT       NOT NULL REFERENCES users (id),
    agent_id    BIGINT       REFERENCES users (id),          -- NULL until assigned
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE ticket_comments (
    id         BIGSERIAL PRIMARY KEY,
    ticket_id  BIGINT      NOT NULL REFERENCES tickets (id) ON DELETE CASCADE,
    author_id  BIGINT      NOT NULL REFERENCES users (id),
    message    TEXT        NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_tickets_status      ON tickets (status);
CREATE INDEX idx_tickets_agent_id    ON tickets (agent_id);
CREATE INDEX idx_tickets_customer_id ON tickets (customer_id);
CREATE INDEX idx_comments_ticket_id  ON ticket_comments (ticket_id);

-- Starter categories (users are created through the signup API so passwords get hashed by the app)
INSERT INTO categories (name) VALUES
    ('Billing'),
    ('Technical'),
    ('Account'),
    ('General'),
    ('Feature Request');
