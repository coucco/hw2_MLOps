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
    kafka_group_name = 'clickhouse_optimized',
    kafka_format = 'JSONEachRow',
    kafka_num_consumers = 1;

CREATE TABLE IF NOT EXISTS hw2.transactions_optimized
(
    us_state LowCardinality(String),
    cat_id_state AggregateFunction(argMax, String, Float64),
    amount_state AggregateFunction(max, Float64)
)
ENGINE = AggregatingMergeTree
ORDER BY us_state;

CREATE MATERIALIZED VIEW IF NOT EXISTS hw2.transactions_optimized_mv
TO hw2.transactions_optimized
AS SELECT
    us_state,
    argMaxState(cat_id, amount) AS cat_id_state,
    maxState(amount) AS amount_state
FROM hw2.kafka_transactions
GROUP BY us_state;
