CREATE TABLE IF NOT EXISTS reconciliation_checkpoint (
    node                    VARCHAR(20) PRIMARY KEY,
    last_inserted_timestamp TIMESTAMP
);

CREATE TABLE IF NOT EXISTS reconciliation_item (
    id                      BIGSERIAL PRIMARY KEY,
    node                    VARCHAR(20) NOT NULL,
    pa_fiscal_code          VARCHAR(20) NOT NULL,
    notice_id               VARCHAR(30) NOT NULL,
    payment_token           VARCHAR(100) NOT NULL,
    creditor_reference_id   VARCHAR(30),
    snapshot_id             BIGINT NOT NULL,
    snapshot_status         VARCHAR(30) NOT NULL,
    snapshot_inserted_ts    TIMESTAMP NOT NULL,
    inserted_by             VARCHAR(100),
    step2_state             VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    step2_status_code       VARCHAR(50),
    step3_state             VARCHAR(20) NOT NULL DEFAULT 'WAITING',
    attempts                INTEGER NOT NULL DEFAULT 0,
    last_error              VARCHAR(1000),
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_reconciliation_item
    UNIQUE (node, pa_fiscal_code, notice_id, payment_token)
    );

CREATE INDEX IF NOT EXISTS idx_reconciliation_item_pending
    ON reconciliation_item (node, id)
    WHERE step2_state = 'PENDING' OR step3_state = 'PENDING';