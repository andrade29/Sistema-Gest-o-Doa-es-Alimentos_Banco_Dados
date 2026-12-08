-- =====================================================================
-- Consulta 04 - Junção
-- Enunciado: Listar todas as doações com o doador da oferta, a instituição beneficiária, a central e o status.
-- =====================================================================

USE doacoes_alimentos;

SELECT dc.ID_DOACAO, dr.NOME AS DOADOR, i.NOME AS INSTITUICAO,
       c.NOME AS CENTRAL, dc.STATUS_DOACAO, dc.DATA_LIMITE
FROM DOACAO dc
JOIN OFERTA      o  ON o.ID_OFERTA      = dc.ID_OFERTA
JOIN DOADOR      dr ON dr.ID_DOADOR     = o.ID_DOADOR
JOIN INSTITUICAO i  ON i.ID_INSTITUICAO = dc.ID_INSTITUICAO
JOIN CENTRAL     c  ON c.ID_CENTRAL     = dc.ID_CENTRAL
ORDER BY dc.ID_DOACAO;
