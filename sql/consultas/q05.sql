-- =====================================================================
-- Consulta 05 - Junção
-- Enunciado: Encontrar as doações confirmadas cujo prazo de retirada já venceu (data de referência 06/12/2026) e que não foram retiradas, com o contato da instituição.
-- =====================================================================

USE doacoes_alimentos;

SELECT dc.ID_DOACAO, i.NOME AS INSTITUICAO, i.TELEFONE,
       dc.DATA_LIMITE, DATEDIFF('2026-12-06', dc.DATA_LIMITE) AS DIAS_DE_ATRASO
FROM DOACAO dc
JOIN INSTITUICAO i ON i.ID_INSTITUICAO = dc.ID_INSTITUICAO
WHERE dc.STATUS_DOACAO = 'CONFIRMADA'
  AND dc.DATA_LIMITE < '2026-12-06';
