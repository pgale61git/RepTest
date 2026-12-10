-- CREATE TABLE statements derived from source_help_table.txt

DROP INDEX IF EXISTS idxjtsno_ticket\p\g
DROP INDEX IF EXISTS idxtransdate_ticket\p\g
DROP INDEX IF EXISTS x_batchnosumm\p\g
DROP TABLE IF EXISTS mcr_acctg_trans_summ\p\g
DROP TABLE IF EXISTS mcr_acctg_trans_ticket\p\g
DROP TABLE IF EXISTS mcr_endorse_summary\p\g
DROP TABLE IF EXISTS orig_borr_validation\p\g

-- Page size 8192 tables

CREATE TABLE mcr_acctg_trans_summ
(
    transno    integer4  NOT NULL,
    br_code    varchar(5) NOT NULL,
    acct_code  char(8)    NOT NULL,
    amount     money      NOT NULL,
    drcr       char(1)    NOT NULL,
    CONSTRAINT mcr_acctg_trans_summ_pk
        PRIMARY KEY (transno, br_code, acct_code, drcr)
)\p\g

CREATE TABLE mcr_acctg_trans_ticket
(
    transno     integer4     NOT NULL,
    transdate   ingresdate   NOT NULL,
    jtsno       char(15)     NOT NULL,
    particulars varchar(200) NOT NULL,
    trans_type  integer2      NOT NULL,
    yn          char(1)      NOT NULL,
    CONSTRAINT mcr_acctg_trans_ticket_pk PRIMARY KEY (transno)
)\p\g

-- Secondary indexes for mcr_acctg_trans_ticket
CREATE INDEX idxjtsno_ticket
    ON mcr_acctg_trans_ticket (jtsno)\p\g

CREATE INDEX idxtransdate_ticket
    ON mcr_acctg_trans_ticket (transdate)\p\g

-- CREATE TABLE statements from the second source section
-- Page size 4096 table

CREATE TABLE mcr_endorse_summary
(
    br_cd             varchar(5)  NOT NULL,
    batch_no          varchar(20) NOT NULL,
    source_cd         integer1,
    endorsed_by       varchar(25) NOT NULL,
    endorsed_date     ingresdate  NOT NULL,
    approved_by       varchar(25),
    reject_date       ingresdate,
    no_accts_endorsed integer4,
    remarks           varchar(100),
    status_cd         integer1,
    transno           integer4,
    ropa_status       integer2,
    ropa_acceptby     varchar(25),
    accept_date       ingresdate,
    ropa_approveby    varchar(25),
    approve_date      ingresdate,
    endorse_type      integer1,
    CONSTRAINT mcr_endorse_summary_pk PRIMARY KEY (batch_no)
)\p\g

CREATE INDEX x_batchnosumm
    ON mcr_endorse_summary (batch_no)\p\g

CREATE TABLE orig_borr_validation
(
    applicno  varchar(15) NOT NULL,
    bcd       integer1    NOT NULL,
    bv_date   ingresdate  NOT NULL,
    validator varchar(45),
    remarks   varchar(100),
    CONSTRAINT orig_borr_validation_pk
        PRIMARY KEY (applicno, bcd, bv_date)
)\p\g

-- Set the physical table structures reported by HELP TABLE
MODIFY mcr_acctg_trans_summ TO BTREE UNIQUE
    ON transno, br_code, acct_code, drcr\p\g

MODIFY mcr_acctg_trans_ticket TO BTREE UNIQUE
    ON transno\p\g

MODIFY mcr_endorse_summary TO BTREE UNIQUE
    ON batch_no\p\g

MODIFY orig_borr_validation TO BTREE UNIQUE
    ON applicno, bcd, bv_date\p\g
