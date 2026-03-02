# Elasticsearch for Magento (Railway)

Elasticsearch/OpenSearch-compatible service for the Magento stack on Railway. Based on [railwayapp-templates/elasticsearch](https://github.com/railwayapp-templates/elasticsearch).

## What this image does

- **Preconfigured `elasticsearch.yml`**  
  Disables mmap (`node.store.allow_mmap: "false"`) so you don't need to set `vm.max_map_count` (often not possible on cloud hosts). Single-node, security enabled, data on `/esdata`.

- **Volume permissions**  
  Entrypoint runs `chown` on `/esdata` so the Elasticsearch user (non-root) can write to the volume mounted as root.

- **Anonymous healthcheck**  
  Anonymous user with `anonymous_role` (cluster monitor) so Railway can healthcheck the service.

## Build

```bash
docker build -t magento-elasticsearch ./elasticsearch
```

## Run locally

Mount a volume for data and expose the HTTP port (default 9200):

```bash
docker run -p 9200:9200 -v esdata:/esdata magento-elasticsearch
```

## Railway

Use this folder as the **root** for a separate Railway service (Dockerfile build). Attach a volume at **mount path** `/esdata`.

### Template variables (same as Railway original)

Set these variables in the Railway template so they exist at install time, matching the [original Elasticsearch template](https://github.com/railwayapp-templates/elasticsearch):

| Variable            | Value              | Description |
|---------------------|--------------------|-------------|
| `ELASTIC_PASSWORD`  | `${{secret(32)}}`  | Random password for user `elastic`; generated once per deploy. |
| `ELASTIC_USERNAME`  | `elastic`          | Built-in superuser username. |
| `ES_JAVA_OPTS`      | `-Xms500m -Xmx4g`  | JVM heap (min 500m, max 4g). |
| `PORT`              | `9200`             | HTTP port; Railway uses this to expose the service. |

The official Elasticsearch image uses `ELASTIC_PASSWORD` and `ELASTIC_USERNAME` on first boot. The Magento service can reference the same password with `${{Elasticsearch.ELASTIC_PASSWORD}}` (see main README).

## Version

Default: Elasticsearch **8.19.10** (build arg `ELASTICSEARCH_VERSION`). For upgrades, see [Elasticsearch upgrade guide](https://www.elastic.co/docs/deploy-manage/upgrade/deployment-or-cluster/upgrade-717).
"# elasticsearch-railway" 
"# elasticsearch-railway" 
"# elasticsearch-railway" 
