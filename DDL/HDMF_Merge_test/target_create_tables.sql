-- CREATE TABLE statements derived from target_help_table.txt

DROP INDEX IF EXISTS idxjtsno_ticket\p\g
DROP INDEX IF EXISTS idxtransdate_ticket\p\g
DROP INDEX IF EXISTS x_batchnosumm2\p\g
DROP TABLE IF EXISTS mcr_acctg_trans_summ\p\g
DROP TABLE IF EXISTS mcr_acctg_trans_ticket\p\g
DROP TABLE IF EXISTS mcrandorig\p\g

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

CREATE INDEX idxjtsno_ticket
    ON mcr_acctg_trans_ticket (jtsno)\p\g

CREATE INDEX idxtransdate_ticket
    ON mcr_acctg_trans_ticket (transdate)\p\g

CREATE TABLE mcrandorig
(
    br_cd     varchar(5)  NOT NULL,
    batch_no  varchar(20) NOT NULL,
    source_cd integer1,
    endorsed_by varchar(25) NOT NULL,
    applicno  varchar(15) NOT NULL,
    bcd       integer1    NOT NULL,
    bv_date   ingresdate  NOT NULL,
    validator varchar(45),
    remarks   varchar(100),
    CONSTRAINT mcrandorig_pk
        PRIMARY KEY (batch_no, applicno, bcd, bv_date)
)\p\g

CREATE INDEX x_batchnosumm2
    ON mcrandorig (batch_no)\p\g

-- Set the physical table structures reported by HELP TABLE
MODIFY mcr_acctg_trans_summ TO BTREE UNIQUE
    ON transno, br_code, acct_code, drcr\p\g

MODIFY mcr_acctg_trans_ticket TO BTREE UNIQUE
    ON transno\p\g

MODIFY mcrandorig TO BTREE UNIQUE
    ON batch_no, applicno, bcd, bv_date\p\g
