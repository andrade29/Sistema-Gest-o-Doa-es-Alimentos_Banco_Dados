-- =====================================================================
-- Consulta 16 - Agregação
-- Enunciado: Calcular a quantidade média solicitada por item para cada tipo de instituição, considerando só os tipos com pelo menos 3 itens pedidos, da maior para a menor média.
-- =====================================================================

USE doacoes_alimentos;

SELECT i.TIPO, COUNT(*) AS ITENS_PEDIDOS,
       ROUND(AVG(ip.QTD_SOLICITADA), 2) AS MEDIA_SOLICITADA
FROM INSTITUICAO i
JOIN PEDIDO      p  ON p.ID_INSTITUICAO = i.ID_INSTITUICAO
JOIN ITEM_PEDIDO ip ON ip.ID_PEDIDO     = p.ID_PEDIDO
GROUP BY i.TIPO
HAVING COUNT(*) >= 3
ORDER BY MEDIA_SOLICITADA DESC;
