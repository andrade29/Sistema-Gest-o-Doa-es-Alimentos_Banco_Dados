-- =====================================================================
-- Sistema de Gestão de Doações de Alimentos - ICT/UNIFESP
-- SGBD: MariaDB | 02_alimento.sql - cria a tabela ALIMENTO
-- =====================================================================

USE doacoes_alimentos;

-- ---------------------------------------------------------------------
-- ALIMENTO: tipo de alimento (catálogo)
-- ---------------------------------------------------------------------
CREATE TABLE ALIMENTO (
    ID_ALIMENTO INT          NOT NULL AUTO_INCREMENT,
    NOME        VARCHAR(80)  NOT NULL,
    DESCRICAO   VARCHAR(200),
    CATEGORIA   VARCHAR(30)  NOT NULL,
    UNIDADE     VARCHAR(10)  NOT NULL,   -- KG, L, UN, PCT, CX
    CONSTRAINT PK_ALIMENTO PRIMARY KEY (ID_ALIMENTO)
);
