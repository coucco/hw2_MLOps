import argparse
import csv
import json
import time

from kafka import KafkaProducer
from kafka.errors import NoBrokersAvailable

parser = argparse.ArgumentParser()
parser.add_argument("--file", default="data/train.csv")
args = parser.parse_args()

while True:
    try:
        producer = KafkaProducer(
            bootstrap_servers="localhost:9094",
            value_serializer=lambda value: json.dumps(value).encode("utf-8")
        )
        break
    except NoBrokersAvailable:
        time.sleep(2)

with open(args.file, newline="", encoding="utf-8-sig") as file:
    for row in csv.DictReader(file):
        producer.send("transactions", {
            "us_state": row["us_state"],
            "cat_id": str(row["cat_id"]),
            "amount": float(row["amount"])
        })

producer.flush()
producer.close()
