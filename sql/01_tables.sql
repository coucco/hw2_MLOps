CREATE DATABASE IF NOT EXISTS hw2;

CREATE TABLE IF NOT EXISTS hw2.kafka_transactions
(
    us_state String,
    cat_id String,
    amount Float64
)
ENGINE = Kafka
SETTINGS
    kafka_broker_list = 'kafka:9092',
    kafka_topic_list = 'transactions',
    kafka_group_name = 'clickhouse',
    kafka_format = 'JSONEachRow',
    kafka_num_consumers = 1;

CREATE TABLE IF NOT EXISTS hw2.transactions
(
    us_state LowCardinality(String),
    cat_id String,
    amount Float64
)
ENGINE = MergeTree
ORDER BY (us_state, amount);

CREATE MATERIALIZED VIEW IF NOT EXISTS hw2.transactions_mv
TO hw2.transactions
AS SELECT us_state, cat_id, amount
FROM hw2.kafka_transactions;
