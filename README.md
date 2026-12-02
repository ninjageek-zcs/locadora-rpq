# Locadora

Sistema web simples de locadora de filmes, feito em Ruby on Rails com SQLite.
Não possui login nem autenticação: qualquer pessoa com acesso local usa o sistema diretamente.

## Requisitos

- Ruby 3.2 ou superior
- Rails 8.1
- SQLite 3 (já vem com o Rails via gem `sqlite3`)

## Como rodar localmente

```bash
bundle install
rails db:setup
rails s
```

Depois acesse <http://localhost:3000>.

Para recriar o banco do zero:

```bash
rails db:drop db:setup
```

## Telas

- **Filmes** (`/filmes`): lista com título, gênero, ano e situação (Disponível/Alugado). Permite cadastrar, editar e excluir.
- **Clientes** (`/clientes`): lista com nome, telefone e e-mail. Permite cadastrar, editar e excluir.
- **Nova locação** (`/locacoes/new`): escolha de cliente e filme. A data de retirada é registrada automaticamente.
- **Locações em aberto** (`/locacoes`): lista das locações ainda não devolvidas, com o botão **Devolver**.

## Regra de negócio

A disponibilidade de um filme é **derivada** das locações em aberto: não existe campo "status" no banco.
Um filme com locação em aberto não pode ser alugado novamente até que a devolução seja registrada.

A regra é garantida em duas camadas:

1. Validação no model `Locacao`, com a mensagem: "Filme já está alugado. Registre a devolução antes de alugar novamente."
2. Índice único parcial no SQLite (`locacoes.filme_id` onde `data_devolucao IS NULL`), que impede duas locações abertas para o mesmo filme mesmo em caso de concorrência.

A devolução preenche `data_devolucao`, fecha a locação e libera o filme automaticamente.

## Testes

```bash
rails test
```

Os testes cobrem:

- bloqueio de alugar um filme que já está alugado, sem criar nova locação;
- liberação do filme após a devolução;
- garantia do índice único parcial no banco;
- obrigatoriedade de nome de cliente e título de filme.

## Estrutura principal

- `app/models/cliente.rb`, `app/models/filme.rb`, `app/models/locacao.rb`
- `app/controllers/clientes_controller.rb`, `app/controllers/filmes_controller.rb`, `app/controllers/locacoes_controller.rb`
- `app/views/clientes`, `app/views/filmes`, `app/views/locacoes`
- `db/migrate`: criação das tabelas e do índice único parcial
- `test/models` e `test/controllers`: testes automatizados
