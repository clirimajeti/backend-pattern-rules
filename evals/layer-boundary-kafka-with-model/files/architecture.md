# Architecture

This is the confirmed architecture model of the Kafka clients module.

<!-- archmyrules:model -->
```json
{
  "archmyrules": 1,
  "status": "confirmed",
  "sections": [
    {
      "root": "clients",
      "stack": "jvm",
      "packages": [],
      "layers": [],
      "modules": [
        {
          "name": "consumer",
          "path": "src/main/java/org/apache/kafka/clients/consumer",
          "publicApi": [
            "src/main/java/org/apache/kafka/clients/consumer/*.java"
          ]
        },
        {
          "name": "producer",
          "path": "src/main/java/org/apache/kafka/clients/producer",
          "publicApi": [
            "src/main/java/org/apache/kafka/clients/producer/*.java"
          ]
        }
      ],
      "rules": [
        {
          "id": "producer-no-consumer-internals",
          "kind": "boundary",
          "text": "The producer uses only the consumer's public API, never org.apache.kafka.clients.consumer.internals.",
          "reason": "Consumer internals change without notice; the producer depends on the public consumer API only.",
          "tool": "ArchUnit",
          "source": "doc",
          "violations": []
        }
      ],
      "conflicts": []
    }
  ]
}
```
<!-- /archmyrules:model -->
