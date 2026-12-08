-- =====================================================================
-- Consulta 09 - Junção
-- Enunciado: Mostrar o motivo de cancelamento de cada doação cancelada, com a instituição e a data do cancelamento.
-- =====================================================================

USE doacoes_alimentos;

SELECT dc.ID_DOACAO, i.NOME AS INSTITUICAO, h.DATA_HORA, h.OBSERVACAO AS MOTIVO
FROM HISTORICO_DOACAO h
JOIN DOACAO      dc ON dc.ID_DOACAO     = h.ID_DOACAO
JOIN INSTITUICAO i  ON i.ID_INSTITUICAO = dc.ID_INSTITUICAO
WHERE h.ETAPA = 'CANCELAMENTO'
ORDER BY h.DATA_HORA;
