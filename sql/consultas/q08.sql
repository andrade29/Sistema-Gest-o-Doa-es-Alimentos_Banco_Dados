-- =====================================================================
-- Consulta 08 - Junção
-- Enunciado: Compatibilizar oferta e pedido: para cada item de pedido em aberto, mostrar as ofertas disponíveis do mesmo alimento e o doador.
-- =====================================================================

USE doacoes_alimentos;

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
ORDER BY a.NOME, i.NOME;
