# Baozi Store — API REST

API REST para cadastro de clientes, produtos e pedidos da Baozi Store, desenvolvida como atividade prática da disciplina de Desenvolvimento Web Back-End.

Java 17 · Spring Boot 3.3.5 · Spring Data JPA · H2 (em memória) · Lombok · Maven

## Como executar

```bash
./mvnw spring-boot:run
```

No Windows, `run.ps1` faz o mesmo usando o JDK 17 local. A API sobe em `http://localhost:8080`.

Console do H2: `http://localhost:8080/h2-console` — JDBC URL `jdbc:h2:mem:baozi`, usuário `sa`, senha em branco.

O banco é em memória: os dados são apagados a cada reinício.

## Endpoints

| Recurso | Rotas |
|---|---|
| Clientes | `POST /clientes` · `GET /clientes` · `GET /clientes/{id}` · `PUT /clientes/{id}` · `DELETE /clientes/{id}` |
| Produtos | `POST /produtos` · `GET /produtos` · `GET /produtos/{id}` · `PUT /produtos/{id}` · `DELETE /produtos/{id}` |
| Pedidos | `POST /pedidos` · `GET /pedidos` · `GET /pedidos/{id}` · `PUT /pedidos/{id}` · `DELETE /pedidos/{id}` |

`POST` responde `201 Created`, `GET` e `PUT` respondem `200 OK`, `DELETE` responde `204 No Content` e IDs inexistentes respondem `404 Not Found`.

## Modelo de dados

| Entidade | Campos |
|---|---|
| `Cliente` | `id`, `nome`, `clienteDesde` (preenchido com a data atual no cadastro) |
| `Produto` | `id`, `nome`, `preco`, `estoque` |
| `Pedido` | `id`, `clienteId`, `produtoId`, `quantidade` |

Exemplos de corpo para `POST`:

```json
{ "nome": "Miguel Furusato Dias de Carvalho5249454" }
```

```json
{ "nome": "Baozi de carne", "preco": 8.50, "estoque": true }
```

```json
{ "clienteId": 1, "produtoId": 1, "quantidade": 10 }
```

## Estrutura

```
src/main/java/com/baozi/store
├── model/        entidades JPA
├── repository/   interfaces Spring Data JPA
└── controller/   endpoints REST
```

## Testes manuais

As requisições usadas nos testes estão em `postman/`. Importe a coleção `Baozi-Store-URLs-Literais.postman_collection.json` no Postman e execute na ordem numérica (1.1, 2.1, 3.1, depois as consultas e por fim o DELETE). A coleção `Baozi-Store.postman_collection.json` usa variáveis em vez de IDs fixos.
