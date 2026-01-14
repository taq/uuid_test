# Exemplo de uso dos UUIDv7

Rodar com:

```
bundle exec rails server
```

## Rodando container com PostgreSQL 18

```
docker run -d \
  --name pg18-test \
  -e POSTGRES_PASSWORD=postgres \
  -p 5433:5432 \
  postgres:18
``
