-- =====================================================================
-- Sistema de Gestão de Doações de Alimentos - ICT/UNIFESP
-- SGBD: MariaDB | 03_lote.sql - cria a tabela LOTE
-- =====================================================================

USE doacoes_alimentos;

-- ---------------------------------------------------------------------
-- LOTE: cada lote é de um alimento, com quantidade e validade próprias
-- ---------------------------------------------------------------------
CREATE TABLE LOTE (
    ID_LOTE         INT           NOT NULL AUTO_INCREMENT,
    QTD_TOTAL       DECIMAL(10,2) NOT NULL,
    DATA_FABRICACAO DATE,                       -- quando aplicável
    DATA_VALIDADE   DATE          NOT NULL,
    APTO_CONSUMO    BOOLEAN       NOT NULL DEFAULT TRUE,
    ID_ALIMENTO     INT           NOT NULL,
    CONSTRAINT PK_LOTE          PRIMARY KEY (ID_LOTE),
    CONSTRAINT FK_LOTE_ALIMENTO FOREIGN KEY (ID_ALIMENTO) REFERENCES ALIMENTO (ID_ALIMENTO),
    CONSTRAINT CK_LOTE_QTD      CHECK (QTD_TOTAL > 0),
    CONSTRAINT CK_LOTE_DATAS    CHECK (DATA_FABRICACAO IS NULL OR DATA_FABRICACAO <= DATA_VALIDADE)
);
