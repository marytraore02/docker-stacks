FROM flink:1.19.0-scala_2.12-java17

# Connecteur Kafka (SQL fat-jar) pour Flink 1.19
RUN wget -P /opt/flink/lib \
    https://repo1.maven.org/maven2/org/apache/flink/flink-sql-connector-kafka/3.2.0-1.19/flink-sql-connector-kafka-3.2.0-1.19.jar

# Connecteur JDBC pour Flink 1.19
RUN wget -P /opt/flink/lib \
    https://repo1.maven.org/maven2/org/apache/flink/flink-connector-jdbc/3.3.0-1.19/flink-connector-jdbc-3.3.0-1.19.jar

# Format JSON (indispensable pour 'format' = 'json')
RUN wget -P /opt/flink/lib \
    https://repo1.maven.org/maven2/org/apache/flink/flink-json/1.19.0/flink-json-1.19.0.jar

# Driver ClickHouse (classifier 'all' = toutes les dépendances incluses)
RUN wget -P /opt/flink/lib \
    https://repo1.maven.org/maven2/com/clickhouse/clickhouse-jdbc/0.6.3/clickhouse-jdbc-0.6.3-all.jar