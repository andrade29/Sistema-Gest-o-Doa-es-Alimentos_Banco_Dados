-- Q01-Q10: junção | Q11-Q13: LEFT/RIGHT JOIN | Q14-Q18: agregação
-- =====================================================================

USE doacoes_alimentos;

-- =====================================================================
-- Consulta 01 - Junção
-- Enunciado: Listar as ofertas disponíveis com o nome e o tipo do doador, da mais antiga para a mais recente.
-- =====================================================================

SELECT o.ID_OFERTA, o.DATA_CADASTRO, d.NOME AS DOADOR, d.TIPO
FROM OFERTA o
JOIN DOADOR d ON d.ID_DOADOR = o.ID_DOADOR
WHERE o.STATUS_OFERTA = 'DISPONIVEL'
ORDER BY o.DATA_CADASTRO;

-- =====================================================================
-- Consulta 02 - Junção
-- Enunciado: Mostrar os itens das ofertas disponíveis: alimento, quantidade ofertada, unidade e validade do lote.
-- =====================================================================

SELECT o.ID_OFERTA, a.NOME AS ALIMENTO, io.QTD_OFERTADA, a.UNIDADE,
       l.ID_LOTE, l.DATA_VALIDADE
FROM ITEM_OFERTA io
JOIN OFERTA   o ON o.ID_OFERTA   = io.ID_OFERTA
JOIN LOTE     l ON l.ID_LOTE     = io.ID_LOTE
JOIN ALIMENTO a ON a.ID_ALIMENTO = l.ID_ALIMENTO
WHERE o.STATUS_OFERTA = 'DISPONIVEL'
ORDER BY o.ID_OFERTA, a.NOME;

-- =====================================================================
-- Consulta 03 - Junção
-- Enunciado: Listar os lotes em ofertas disponíveis ou reservadas que vencem até 15/12/2026, com o doador e o alimento, para priorizar a retirada.
-- =====================================================================

SELECT l.ID_LOTE, a.NOME AS ALIMENTO, l.DATA_VALIDADE, io.QTD_OFERTADA,
       d.NOME AS DOADOR, o.STATUS_OFERTA
FROM LOTE l
JOIN ALIMENTO    a  ON a.ID_ALIMENTO = l.ID_ALIMENTO
JOIN ITEM_OFERTA io ON io.ID_LOTE    = l.ID_LOTE
JOIN OFERTA      o  ON o.ID_OFERTA   = io.ID_OFERTA
JOIN DOADOR      d  ON d.ID_DOADOR   = o.ID_DOADOR
WHERE o.STATUS_OFERTA IN ('DISPONIVEL', 'RESERVADA')
  AND l.DATA_VALIDADE <= '2026-12-15'
ORDER BY l.DATA_VALIDADE;

-- =====================================================================
-- Consulta 04 - Junção
-- Enunciado: Listar todas as doações com o doador da oferta, a instituição beneficiária, a central e o status.
-- =====================================================================

SELECT dc.ID_DOACAO, dr.NOME AS DOADOR, i.NOME AS INSTITUICAO,
       c.NOME AS CENTRAL, dc.STATUS_DOACAO, dc.DATA_LIMITE
FROM DOACAO dc
JOIN OFERTA      o  ON o.ID_OFERTA      = dc.ID_OFERTA
JOIN DOADOR      dr ON dr.ID_DOADOR     = o.ID_DOADOR
JOIN INSTITUICAO i  ON i.ID_INSTITUICAO = dc.ID_INSTITUICAO
JOIN CENTRAL     c  ON c.ID_CENTRAL     = dc.ID_CENTRAL
ORDER BY dc.ID_DOACAO;

-- =====================================================================
-- Consulta 05 - Junção
-- Enunciado: Encontrar as doações confirmadas cujo prazo de retirada já venceu (data de referência 06/12/2026) e que não foram retiradas, com o contato da instituição.
-- =====================================================================

SELECT dc.ID_DOACAO, i.NOME AS INSTITUICAO, i.TELEFONE,
       dc.DATA_LIMITE, DATEDIFF('2026-12-06', dc.DATA_LIMITE) AS DIAS_DE_ATRASO
FROM DOACAO dc
JOIN INSTITUICAO i ON i.ID_INSTITUICAO = dc.ID_INSTITUICAO
WHERE dc.STATUS_DOACAO = 'CONFIRMADA'
  AND dc.DATA_LIMITE < '2026-12-06';

-- =====================================================================
-- Consulta 06 - Junção
-- Enunciado: Listar as doações já retiradas, com a instituição, o doador e quantos dias a retirada levou desde a confirmação.
-- =====================================================================

SELECT dc.ID_DOACAO, i.NOME AS INSTITUICAO, dr.NOME AS DOADOR,
       dc.DATA_RECEBIMENTO, dc.DATA_RETIRADA,
       DATEDIFF(dc.DATA_RETIRADA, dc.DATA_RECEBIMENTO) AS DIAS_ATE_RETIRADA
FROM DOACAO dc
JOIN INSTITUICAO i  ON i.ID_INSTITUICAO = dc.ID_INSTITUICAO
JOIN OFERTA      o  ON o.ID_OFERTA      = dc.ID_OFERTA
JOIN DOADOR      dr ON dr.ID_DOADOR     = o.ID_DOADOR
WHERE dc.STATUS_DOACAO = 'RETIRADA'
ORDER BY dc.DATA_RETIRADA;

-- =====================================================================
-- Consulta 07 - Junção
-- Enunciado: Listar o que cada instituição está pedindo nos pedidos em aberto: alimento, quantidade e unidade.
-- =====================================================================

SELECT i.NOME AS INSTITUICAO, p.ID_PEDIDO, p.DATA_SOLICITADA,
       a.NOME AS ALIMENTO, ip.QTD_SOLICITADA, a.UNIDADE
FROM INSTITUICAO i
JOIN PEDIDO      p  ON p.ID_INSTITUICAO = i.ID_INSTITUICAO
JOIN ITEM_PEDIDO ip ON ip.ID_PEDIDO     = p.ID_PEDIDO
JOIN ALIMENTO    a  ON a.ID_ALIMENTO    = ip.ID_ALIMENTO
WHERE p.STATUS_PEDIDO = 'ABERTO'
ORDER BY i.NOME, p.ID_PEDIDO, a.NOME;

-- =====================================================================
-- Consulta 08 - Junção
-- Enunciado: Compatibilizar oferta e pedido: para cada item de pedido em aberto, mostrar as ofertas disponíveis do mesmo alimento e o doador.
-- =====================================================================

SELECT i.NOME AS INSTITUICAO, a.NOME AS ALIMENTO, ip.QTD_SOLICITADA,
       o.ID_OFERTA, d.NOME AS DOADOR, io.QTD_OFERTADA, l.DATA_VALIDADE
FROM ITEM_PEDIDO ip
JOIN PEDIDO      p  ON p.ID_PEDIDO      = ip.ID_PEDIDO
JOIN INSTITUICAO i  ON i.ID_INSTITUICAO = p.ID_INSTITUICAO
JOIN ALIMENTO    a  ON a.ID_ALIMENTO    = ip.ID_ALIMENTO
JOIN LOTE        l  ON l.ID_ALIMENTO    = ip.ID_ALIMENTO
JOIN ITEM_OFERTA io ON io.ID_LOTE       = l.ID_LOTE
JOIN OFERTA      o  ON o.ID_OFERTA      = io.ID_OFERTA
JOIN DOADOR      d  ON d.ID_DOADOR      = o.ID_DOADOR
WHERE p.STATUS_PEDIDO = 'ABERTO'
  AND o.STATUS_OFERTA = 'DISPONIVEL'
ORDER BY a.NOME, i.NOME, o.ID_OFERTA;

-- =====================================================================
-- Consulta 09 - Junção
-- Enunciado: Mostrar o motivo de cancelamento de cada doação cancelada, com a instituição e a data do cancelamento.
-- =====================================================================

SELECT dc.ID_DOACAO, i.NOME AS INSTITUICAO, h.DATA_HORA, h.OBSERVACAO AS MOTIVO
FROM HISTORICO_DOACAO h
JOIN DOACAO      dc ON dc.ID_DOACAO     = h.ID_DOACAO
JOIN INSTITUICAO i  ON i.ID_INSTITUICAO = dc.ID_INSTITUICAO
WHERE h.ETAPA = 'CANCELAMENTO'
ORDER BY h.DATA_HORA;

-- =====================================================================
-- Consulta 10 - Junção
-- Enunciado: Listar os abrigos e asilos com a central de distribuição a que estão vinculados e o telefone da central.
-- =====================================================================

SELECT i.NOME AS INSTITUICAO, i.TIPO, c.NOME AS CENTRAL, c.TELEFONE AS TELEFONE_CENTRAL
FROM INSTITUICAO i
JOIN CENTRAL c ON c.ID_CENTRAL = i.ID_CENTRAL
WHERE i.TIPO IN ('ABRIGO', 'ASILO')
ORDER BY i.TIPO, i.NOME;

-- =====================================================================
-- Consulta 11 - LEFT JOIN
-- Enunciado: Listar todos os doadores com suas ofertas, incluindo os doadores que ainda não cadastraram nenhuma oferta.
-- =====================================================================

SELECT d.ID_DOADOR, d.NOME AS DOADOR, o.ID_OFERTA, o.DATA_CADASTRO, o.STATUS_OFERTA
FROM DOADOR d
LEFT JOIN OFERTA o ON o.ID_DOADOR = d.ID_DOADOR
ORDER BY d.ID_DOADOR, o.ID_OFERTA;

-- =====================================================================
-- Consulta 12 - LEFT JOIN
-- Enunciado: Encontrar os alimentos do catálogo que não têm nenhum lote cadastrado (e, portanto, não podem ser ofertados).
-- =====================================================================

SELECT a.ID_ALIMENTO, a.NOME AS ALIMENTO, a.CATEGORIA
FROM ALIMENTO a
LEFT JOIN LOTE l ON l.ID_ALIMENTO = a.ID_ALIMENTO
WHERE l.ID_LOTE IS NULL
ORDER BY a.ID_ALIMENTO;

-- =====================================================================
-- Consulta 13 - RIGHT JOIN
-- Enunciado: Listar todas as centrais de distribuição com as doações que receberam, incluindo as centrais sem nenhuma doação.
-- =====================================================================

SELECT c.ID_CENTRAL, c.NOME AS CENTRAL, dc.ID_DOACAO, dc.STATUS_DOACAO
FROM DOACAO dc
RIGHT JOIN CENTRAL c ON c.ID_CENTRAL = dc.ID_CENTRAL
ORDER BY c.ID_CENTRAL, dc.ID_DOACAO;

-- =====================================================================
-- Consulta 14 - Agregação
-- Enunciado: Calcular o total ofertado por categoria de alimento (ofertas não canceladas), mostrando só categorias com mais de 100 unidades, do maior para o menor total.
-- =====================================================================

SELECT a.CATEGORIA, SUM(io.QTD_OFERTADA) AS TOTAL_OFERTADO, COUNT(*) AS QTD_ITENS
FROM ITEM_OFERTA io
JOIN LOTE     l ON l.ID_LOTE     = io.ID_LOTE
JOIN ALIMENTO a ON a.ID_ALIMENTO = l.ID_ALIMENTO
JOIN OFERTA   o ON o.ID_OFERTA   = io.ID_OFERTA
WHERE o.STATUS_OFERTA <> 'CANCELADA'
GROUP BY a.CATEGORIA
HAVING SUM(io.QTD_OFERTADA) > 100
ORDER BY TOTAL_OFERTADO DESC;

-- =====================================================================
-- Consulta 15 - Agregação
-- Enunciado: Para os doadores com pelo menos 2 ofertas, mostrar o número de ofertas e o total ofertado, do maior para o menor total.
-- =====================================================================

SELECT d.NOME AS DOADOR, COUNT(DISTINCT o.ID_OFERTA) AS NUM_OFERTAS,
       SUM(io.QTD_OFERTADA) AS TOTAL_OFERTADO
FROM DOADOR d
JOIN OFERTA      o  ON o.ID_DOADOR  = d.ID_DOADOR
JOIN ITEM_OFERTA io ON io.ID_OFERTA = o.ID_OFERTA
GROUP BY d.ID_DOADOR, d.NOME
HAVING COUNT(DISTINCT o.ID_OFERTA) >= 2
ORDER BY TOTAL_OFERTADO DESC, d.NOME;

-- =====================================================================
-- Consulta 16 - Agregação
-- Enunciado: Calcular a quantidade média solicitada por item para cada tipo de instituição, considerando só os tipos com pelo menos 3 itens pedidos, da maior para a menor média.
-- =====================================================================

SELECT i.TIPO, COUNT(*) AS ITENS_PEDIDOS,
       ROUND(AVG(ip.QTD_SOLICITADA), 2) AS MEDIA_SOLICITADA
FROM INSTITUICAO i
JOIN PEDIDO      p  ON p.ID_INSTITUICAO = i.ID_INSTITUICAO
JOIN ITEM_PEDIDO ip ON ip.ID_PEDIDO     = p.ID_PEDIDO
GROUP BY i.TIPO
HAVING COUNT(*) >= 3
ORDER BY MEDIA_SOLICITADA DESC;

-- =====================================================================
-- Consulta 17 - Agregação
-- Enunciado: Para as centrais com pelo menos 2 doações, contar o total de doações, quantas foram retiradas e quantas foram canceladas, ordenando pelo total.
-- =====================================================================

SELECT c.NOME AS CENTRAL, COUNT(*) AS TOTAL_DOACOES,
       SUM(CASE WHEN dc.STATUS_DOACAO = 'RETIRADA'  THEN 1 ELSE 0 END) AS RETIRADAS,
       SUM(CASE WHEN dc.STATUS_DOACAO = 'CANCELADA' THEN 1 ELSE 0 END) AS CANCELADAS
FROM CENTRAL c
JOIN DOACAO dc ON dc.ID_CENTRAL = c.ID_CENTRAL
GROUP BY c.ID_CENTRAL, c.NOME
HAVING COUNT(*) >= 2
ORDER BY TOTAL_DOACOES DESC, c.NOME;

-- =====================================================================
-- Consulta 18 - Agregação
-- Enunciado: Calcular o saldo ainda não ofertado de cada lote (quantidade total menos o ofertado em ofertas não canceladas), mostrando só lotes com saldo maior que zero, do maior para o menor saldo.
-- =====================================================================

SELECT l.ID_LOTE, a.NOME AS ALIMENTO, l.QTD_TOTAL,
       SUM(io.QTD_OFERTADA) AS QTD_OFERTADA,
       l.QTD_TOTAL - SUM(io.QTD_OFERTADA) AS SALDO
FROM LOTE l
JOIN ALIMENTO    a  ON a.ID_ALIMENTO = l.ID_ALIMENTO
JOIN ITEM_OFERTA io ON io.ID_LOTE    = l.ID_LOTE
JOIN OFERTA      o  ON o.ID_OFERTA   = io.ID_OFERTA
WHERE o.STATUS_OFERTA <> 'CANCELADA'
GROUP BY l.ID_LOTE, a.NOME, l.QTD_TOTAL
HAVING l.QTD_TOTAL - SUM(io.QTD_OFERTADA) > 0
ORDER BY SALDO DESC, l.ID_LOTE;
