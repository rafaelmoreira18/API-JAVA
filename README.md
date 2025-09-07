# Tarefas Backend API (Spring Boot)

API RESTful para gerenciamento de tarefas — trabalho de Desenvolvimento Web (Back end).

## Sobre
- Linguagem: Java 17
- Framework: Spring Boot
- Persistência: PostgreSQL (configuração padrão para `postgres:postgres`)
- CRUD para entidade `Tarefa` com atributos: `id`, `nome`, `dataEntrega`, `responsavel`.

## Endpoints
- `POST /tarefas` — criar tarefa
- `GET /tarefas` — listar todas
- `GET /tarefas/{id}` — buscar por id
- `PUT /tarefas/{id}` — atualizar
- `DELETE /tarefas/{id}` — remover

## Execução local
1. Tenha Maven e JDK 17 instalados.
2. Configure um banco PostgreSQL (ex.: `CREATE DATABASE tarefas_db;`).
3. Ajuste `src/main/resources/application.properties` se suas credenciais forem diferentes.
4. Rodar:
```bash
mvn spring-boot:run
```

## Payloads de exemplo (use no Postman)
**Criar (POST /tarefas)**
```json
{ 
  "nome": "Entrega do trabalho backend",
  "dataEntrega": "2025-09-30",
  "responsavel": "Rafael Felipe Moreira de Araujo - RU4738406"
}
```

**Atualizar (PUT /tarefas/{id})**
```json
{
  "nome": "Entrega do trabalho backend - versão final",
  "dataEntrega": "2025-10-01",
  "responsavel": "Rafael Felipe Moreira de Araujo - RU4738406"
}
```

> **Importante para a avaliação**: sempre inclua nos testes o campo `responsavel` com seu **NOME + RU** exatamente como acima para servir de evidência (prints do Postman).

## Observações
- O arquivo `application.properties` já vem apontando para PostgreSQL local em `localhost:5432` com usuário/senha `postgres` — altere conforme necessário.
- Se quiser que eu gere um arquivo `data.sql` com um registro de exemplo com seu nome e RU, me avise.
