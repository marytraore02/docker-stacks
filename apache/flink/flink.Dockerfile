FROM flink:1.19.0-scala_2.12-java17

# Connecteur Kafka pour Flink 1.19 (version alignée sur la version de Flink)
RUN wget -P /opt/flink/lib \
    https://repo1.maven.org/maven2/org/apache/flink/flink-sql-connector-kafka/3.2.0-1.19/flink-sql-connector-kafka-3.2.0-1.19.jar

# Connecteur JDBC pour Flink 1.19
RUN wget -P /opt/flink/lib \
    https://repo1.maven.org/maven2/org/apache/flink/flink-connector-jdbc/3.3.0-1.19/flink-connector-jdbc-3.3.0-1.19.jar

# Pilote JDBC PostgreSQL (obligatoire : le connecteur JDBC ne l'inclut pas)
RUN wget -P /opt/flink/lib \
    https://jdbc.postgresql.org/download/postgresql-42.7.3.jar