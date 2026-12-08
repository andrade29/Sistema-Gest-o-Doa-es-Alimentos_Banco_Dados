-- =====================================================================
-- Consulta 07 - Junção
-- Enunciado: Listar o que cada instituição está pedindo nos pedidos em aberto: alimento, quantidade e unidade.
-- =====================================================================

USE doacoes_alimentos;

SELECT i.NOME AS INSTITUICAO, p.ID_PEDIDO, p.DATA_SOLICITADA,
       a.NOME AS ALIMENTO, ip.QTD_SOLICITADA, a.UNIDADE
FROM INSTITUICAO i
JOIN PEDIDO      p  ON p.ID_INSTITUICAO = i.ID_INSTITUICAO
JOIN ITEM_PEDIDO ip ON ip.ID_PEDIDO     = p.ID_PEDIDO
JOIN ALIMENTO    a  ON a.ID_ALIMENTO    = ip.ID_ALIMENTO
WHERE p.STATUS_PEDIDO = 'ABERTO'
ORDER BY i.NOME, p.ID_PEDIDO;
