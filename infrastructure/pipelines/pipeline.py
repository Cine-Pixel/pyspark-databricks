import dlt
from pyspark.sql.functions import *

source_path = spark.conf.get("source_path")

@dlt.table(
  name="csv_table",
  comment="Table created from CSV via Terraform pipeline"
)
def csv_table():
    return (
        spark.read
        .option("header", "true")
        .csv(source_path)
    )
