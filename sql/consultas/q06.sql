-- =====================================================================
-- Consulta 06 - Junção
-- Enunciado: Listar as doações já retiradas, com a instituição, o doador e quantos dias a retirada levou desde a confirmação.
-- =====================================================================

USE doacoes_alimentos;

SELECT dc.ID_DOACAO, i.NOME AS INSTITUICAO, dr.NOME AS DOADOR,
       dc.DATA_RECEBIMENTO, dc.DATA_RETIRADA,
       DATEDIFF(dc.DATA_RETIRADA, dc.DATA_RECEBIMENTO) AS DIAS_ATE_RETIRADA
FROM DOACAO dc
JOIN INSTITUICAO i  ON i.ID_INSTITUICAO = dc.ID_INSTITUICAO
JOIN OFERTA      o  ON o.ID_OFERTA      = dc.ID_OFERTA
JOIN DOADOR      dr ON dr.ID_DOADOR     = o.ID_DOADOR
WHERE dc.STATUS_DOACAO = 'RETIRADA'
ORDER BY dc.DATA_RETIRADA;
