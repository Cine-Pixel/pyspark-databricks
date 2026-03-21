from pyspark.sql import SparkSession
from pyspark.sql.functions import avg


spark = SparkSession.builder \
    .appName("Average Calculator") \
    .master("spark://spark-master:7077") \
    .config("spark.hadoop.fs.defaultFS", "hdfs://namenode:9000") \
    .getOrCreate()

# Read CSV
df = spark.read.csv("hdfs://namenode:9000/data/numbers.csv", header=True, inferSchema=True)

# Calculate average
result = df.select(avg("value").alias("avg_value"))

result.show()

spark.stop()
