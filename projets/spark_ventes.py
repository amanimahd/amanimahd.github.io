# Exemple pédagogique assisté par IA — données fictives.
# Nécessite PySpark et Java compatibles.
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, sum

spark = SparkSession.builder.master("local[*]").appName("Ventes").getOrCreate()
data = spark.createDataFrame([("Sport", 4, 50), ("Sport", 6, 50),
                              ("Camping", 3, 80)], ["categorie", "quantite", "prix"])
data = data.withColumn("montant", col("quantite") * col("prix"))
data.groupBy("categorie").agg(sum("montant").alias("total")).show()
spark.stop()
