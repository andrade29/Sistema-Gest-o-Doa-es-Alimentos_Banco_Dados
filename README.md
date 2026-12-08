# Sistema de Gestão de Doações de Alimentos

Trabalho final da disciplina de Banco de Dados – ICT-UNIFESP (noturno)
Profa. Daniela Leal Musa

Aluno: Caio Augusto Lopes de Andrade – 150068

Banco de dados para registrar ofertas de alimentos feitas por supermercados e
distribuidores, pedidos de instituições beneficentes e o acompanhamento das
doações até a retirada. O projeto está ligado às ODS 2 (Fome Zero) e 12
(Consumo e Produção Responsáveis).

**SGBD:** MariaDB 10.11 (cliente DBeaver)

## Estrutura

- `docs/parte1` – relatório da Parte 1 (descrição do problema e modelo ER)
- `docs/diagramas` – diagrama ER atualizado
- `docs/relatorios` – relatório final
- `sql/tabelas` – criação das 11 tabelas (DDL)
- `sql/insert_dados` – inserção dos dados
- `sql/consultas` – as 18 consultas (q01 a q18)

## Como executar

1. Rode os arquivos de `sql/tabelas` na ordem (01 a 11). O `01_doador.sql` recria o banco.
2. Rode os arquivos de `sql/insert_dados` na mesma ordem das tabelas.
3. Rode as consultas de `sql/consultas`.

Também dá para usar os arquivos únicos `criacao_e_insercao.sql` e `consultas.sql`.