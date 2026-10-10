# HW2

## Данные

Скачайте с Kaggle `train.csv` и поместите его в `data/train.csv`
https://www.kaggle.com/t/1918f3f6435300327d38d6c596f97394

Используются колонки:
- `us_state` - штат
- `cat_id` - категория
- `amount` - сумма транзакции

## Запуск

```bash
docker compose up -d
```

```bash
docker compose exec kafka /opt/kafka/bin/kafka-topics.sh --create --if-not-exists --topic transactions --bootstrap-server kafka:9092 --partitions 1 --replication-factor 1
```

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python producer.py
```

## Обычная таблица

```bash
docker compose exec -T clickhouse clickhouse-client --multiquery < sql/01_tables.sql
```

Запрос и результат:

```bash
docker compose exec -T clickhouse clickhouse-client --query "$(cat sql/02_query.sql)" --format CSVWithNames > results.csv
```

## Оптимизированная


Для отдельного теста оптимизированной схемы выполните чистый перезапуск:

```bash
docker compose down -v
docker compose up -d
```

```bash
docker compose exec kafka /opt/kafka/bin/kafka-topics.sh --create --if-not-exists --topic transactions --bootstrap-server kafka:9092 --partitions 1 --replication-factor 1
docker compose exec -T clickhouse clickhouse-client --multiquery < sql/03_optimized_tables.sql
python producer.py
```

Получить результат:

```bash
docker compose exec -T clickhouse clickhouse-client --query "$(cat sql/04_optimized_query.sql)" --format CSVWithNames > results_optimized.csv
```

## Остановка

```bash
docker compose down
```

```bash
docker compose down -v
```
