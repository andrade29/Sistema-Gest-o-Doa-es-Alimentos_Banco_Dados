
SET NAMES utf8mb4;
DROP DATABASE IF EXISTS doacoes_alimentos;
CREATE DATABASE doacoes_alimentos
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE doacoes_alimentos;

-- ---------------------------------------------------------------------
-- DOADOR: supermercados e grandes distribuidores
-- ---------------------------------------------------------------------
CREATE TABLE DOADOR (
    ID_DOADOR   INT          NOT NULL AUTO_INCREMENT,
    NOME        VARCHAR(100) NOT NULL,
    CNPJ        CHAR(18)     NOT NULL,
    TIPO        VARCHAR(20)  NOT NULL,
    TELEFONE    VARCHAR(20),
    EMAIL       VARCHAR(100),
    ENDERECO    VARCHAR(150),
    CONSTRAINT PK_DOADOR      PRIMARY KEY (ID_DOADOR),
    CONSTRAINT UQ_DOADOR_CNPJ UNIQUE (CNPJ),
    CONSTRAINT CK_DOADOR_TIPO CHECK (TIPO IN ('SUPERMERCADO', 'DISTRIBUIDOR'))
);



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



-- ---------------------------------------------------------------------
-- OFERTA: cadastrada por um doador
-- ---------------------------------------------------------------------
CREATE TABLE OFERTA (
    ID_OFERTA     INT         NOT NULL AUTO_INCREMENT,
    DATA_CADASTRO DATE        NOT NULL,
    STATUS_OFERTA VARCHAR(15) NOT NULL DEFAULT 'DISPONIVEL',
    ID_DOADOR     INT         NOT NULL,
    CONSTRAINT PK_OFERTA        PRIMARY KEY (ID_OFERTA),
    CONSTRAINT FK_OFERTA_DOADOR FOREIGN KEY (ID_DOADOR) REFERENCES DOADOR (ID_DOADOR),
    CONSTRAINT CK_OFERTA_STATUS CHECK (STATUS_OFERTA IN ('DISPONIVEL', 'RESERVADA', 'ENCERRADA', 'CANCELADA'))
);



-- ---------------------------------------------------------------------
-- ITEM_OFERTA: liga uma oferta a um lote específico
-- ---------------------------------------------------------------------
CREATE TABLE ITEM_OFERTA (
    ID_ITEM_OFERTA INT           NOT NULL AUTO_INCREMENT,
    QTD_OFERTADA   DECIMAL(10,2) NOT NULL,
    ID_OFERTA      INT           NOT NULL,
    ID_LOTE        INT           NOT NULL,
    CONSTRAINT PK_ITEM_OFERTA        PRIMARY KEY (ID_ITEM_OFERTA),
    CONSTRAINT FK_ITEM_OFERTA_OFERTA FOREIGN KEY (ID_OFERTA) REFERENCES OFERTA (ID_OFERTA) ON DELETE CASCADE,
    CONSTRAINT FK_ITEM_OFERTA_LOTE   FOREIGN KEY (ID_LOTE)   REFERENCES LOTE (ID_LOTE),
    CONSTRAINT UQ_ITEM_OFERTA        UNIQUE (ID_OFERTA, ID_LOTE),   -- um lote aparece uma vez por oferta
    CONSTRAINT CK_ITEM_OFERTA_QTD    CHECK (QTD_OFERTADA > 0)
);



-- ---------------------------------------------------------------------
-- CENTRAL: central de distribuição
-- ---------------------------------------------------------------------
CREATE TABLE CENTRAL (
    ID_CENTRAL     INT           NOT NULL AUTO_INCREMENT,
    NOME           VARCHAR(100)  NOT NULL,
    CNPJ           CHAR(18)      NOT NULL,
    TELEFONE       VARCHAR(20),
    EMAIL          VARCHAR(100),
    ENDERECO       VARCHAR(150),
    CAPACIDADE_ARM DECIMAL(10,2),           -- capacidade de armazenamento em kg
    CONSTRAINT PK_CENTRAL      PRIMARY KEY (ID_CENTRAL),
    CONSTRAINT UQ_CENTRAL_CNPJ UNIQUE (CNPJ),
    CONSTRAINT CK_CENTRAL_CAP  CHECK (CAPACIDADE_ARM IS NULL OR CAPACIDADE_ARM > 0)
);



-- ---------------------------------------------------------------------
-- INSTITUICAO: instituição beneficiária, vinculada a uma central
-- ---------------------------------------------------------------------
CREATE TABLE INSTITUICAO (
    ID_INSTITUICAO INT          NOT NULL AUTO_INCREMENT,
    NOME           VARCHAR(100) NOT NULL,
    CNPJ           CHAR(18)     NOT NULL,
    TIPO           VARCHAR(30)  NOT NULL,   -- ONG, ABRIGO, CRECHE, ASILO...
    TELEFONE       VARCHAR(20),
    EMAIL          VARCHAR(100),
    ENDERECO       VARCHAR(150),
    ID_CENTRAL     INT          NOT NULL,
    CONSTRAINT PK_INSTITUICAO         PRIMARY KEY (ID_INSTITUICAO),
    CONSTRAINT UQ_INSTITUICAO_CNPJ    UNIQUE (CNPJ),
    CONSTRAINT FK_INSTITUICAO_CENTRAL FOREIGN KEY (ID_CENTRAL) REFERENCES CENTRAL (ID_CENTRAL)
);



-- ---------------------------------------------------------------------
-- DOACAO: oferta confirmada e reservada para uma instituição
-- Retirada integral, dentro do prazo (DATA_LIMITE)
-- ---------------------------------------------------------------------
CREATE TABLE DOACAO (
    ID_DOACAO        INT         NOT NULL AUTO_INCREMENT,
    DATA_RECEBIMENTO DATE        NOT NULL,   -- data em que a doação foi confirmada/registrada
    STATUS_DOACAO    VARCHAR(15) NOT NULL DEFAULT 'CONFIRMADA',
    DATA_LIMITE      DATE        NOT NULL,   -- prazo para retirada
    DATA_RETIRADA    DATE,                   -- preenchida só quando retirada
    ID_CENTRAL       INT         NOT NULL,
    ID_OFERTA        INT         NOT NULL,
    ID_INSTITUICAO   INT         NOT NULL,
    CONSTRAINT PK_DOACAO             PRIMARY KEY (ID_DOACAO),
    CONSTRAINT FK_DOACAO_CENTRAL     FOREIGN KEY (ID_CENTRAL)     REFERENCES CENTRAL (ID_CENTRAL),
    CONSTRAINT FK_DOACAO_OFERTA      FOREIGN KEY (ID_OFERTA)      REFERENCES OFERTA (ID_OFERTA),
    CONSTRAINT FK_DOACAO_INSTITUICAO FOREIGN KEY (ID_INSTITUICAO) REFERENCES INSTITUICAO (ID_INSTITUICAO),
    CONSTRAINT CK_DOACAO_STATUS      CHECK (STATUS_DOACAO IN ('CONFIRMADA', 'RETIRADA', 'CANCELADA')),
    CONSTRAINT CK_DOACAO_PRAZO       CHECK (DATA_LIMITE >= DATA_RECEBIMENTO),
    -- só tem data de retirada quem foi retirado, e a retirada é dentro do prazo
    CONSTRAINT CK_DOACAO_RETIRADA    CHECK (
        (STATUS_DOACAO = 'RETIRADA'  AND DATA_RETIRADA IS NOT NULL
             AND DATA_RETIRADA BETWEEN DATA_RECEBIMENTO AND DATA_LIMITE)
     OR (STATUS_DOACAO <> 'RETIRADA' AND DATA_RETIRADA IS NULL)
    )
);



-- ---------------------------------------------------------------------
-- HISTORICO_DOACAO: etapas da doação (rastreabilidade)
-- ---------------------------------------------------------------------
CREATE TABLE HISTORICO_DOACAO (
    ID_HISTORICO INT          NOT NULL AUTO_INCREMENT,
    DATA_HORA    DATETIME     NOT NULL,
    ETAPA        VARCHAR(15)  NOT NULL,
    OBSERVACAO   VARCHAR(200),
    ID_DOACAO    INT          NOT NULL,
    CONSTRAINT PK_HISTORICO        PRIMARY KEY (ID_HISTORICO),
    CONSTRAINT FK_HISTORICO_DOACAO FOREIGN KEY (ID_DOACAO) REFERENCES DOACAO (ID_DOACAO) ON DELETE CASCADE,
    CONSTRAINT CK_HISTORICO_ETAPA  CHECK (ETAPA IN ('CONFIRMACAO', 'RESERVA', 'RETIRADA', 'CANCELAMENTO'))
);



-- ---------------------------------------------------------------------
-- PEDIDO: feito por uma instituição
-- ---------------------------------------------------------------------
CREATE TABLE PEDIDO (
    ID_PEDIDO       INT         NOT NULL AUTO_INCREMENT,
    DATA_SOLICITADA DATE        NOT NULL,
    STATUS_PEDIDO   VARCHAR(15) NOT NULL DEFAULT 'ABERTO',
    ID_INSTITUICAO  INT         NOT NULL,
    CONSTRAINT PK_PEDIDO             PRIMARY KEY (ID_PEDIDO),
    CONSTRAINT FK_PEDIDO_INSTITUICAO FOREIGN KEY (ID_INSTITUICAO) REFERENCES INSTITUICAO (ID_INSTITUICAO),
    CONSTRAINT CK_PEDIDO_STATUS      CHECK (STATUS_PEDIDO IN ('ABERTO', 'ATENDIDO', 'CANCELADO'))
);



-- ---------------------------------------------------------------------
-- ITEM_PEDIDO: alimento e quantidade solicitados em um pedido
-- ---------------------------------------------------------------------
CREATE TABLE ITEM_PEDIDO (
    ID_ITEM_PEDIDO INT           NOT NULL AUTO_INCREMENT,
    QTD_SOLICITADA DECIMAL(10,2) NOT NULL,
    ID_ALIMENTO    INT           NOT NULL,
    ID_PEDIDO      INT           NOT NULL,
    CONSTRAINT PK_ITEM_PEDIDO          PRIMARY KEY (ID_ITEM_PEDIDO),
    CONSTRAINT FK_ITEM_PEDIDO_ALIMENTO FOREIGN KEY (ID_ALIMENTO) REFERENCES ALIMENTO (ID_ALIMENTO),
    CONSTRAINT FK_ITEM_PEDIDO_PEDIDO   FOREIGN KEY (ID_PEDIDO)   REFERENCES PEDIDO (ID_PEDIDO) ON DELETE CASCADE,
    CONSTRAINT UQ_ITEM_PEDIDO          UNIQUE (ID_PEDIDO, ID_ALIMENTO),
    CONSTRAINT CK_ITEM_PEDIDO_QTD      CHECK (QTD_SOLICITADA > 0)
);

-- ====================== INSERÇÃO DE DADOS ======================



-- 6 supermercados e 4 distribuidores (dados fictícios)
-- O doador 10 ainda não cadastrou nenhuma oferta
INSERT INTO DOADOR (ID_DOADOR, NOME, CNPJ, TIPO, TELEFONE, EMAIL, ENDERECO) VALUES
(1,  'Supermercado Bom Preço Vale',      '11.111.111/0001-01', 'SUPERMERCADO', '(12) 3901-1001', 'doacoes@bomprecovale.com.br',   'Av. Andrômeda, 1200 - São José dos Campos/SP'),
(2,  'Mercado Central Jacareí',          '22.222.222/0001-02', 'SUPERMERCADO', '(12) 3951-2002', 'contato@centraljacarei.com.br', 'Rua Barão de Jacareí, 450 - Jacareí/SP'),
(3,  'Atacado do Vale Distribuidora',    '33.333.333/0001-03', 'DISTRIBUIDOR', '(12) 3911-3003', 'social@atacadovale.com.br',     'Rod. Presidente Dutra, km 150 - São José dos Campos/SP'),
(4,  'Supermercado Família Taubaté',     '44.444.444/0001-04', 'SUPERMERCADO', '(12) 3621-4004', 'sac@familiataubate.com.br',     'Av. Independência, 800 - Taubaté/SP'),
(5,  'Distribuidora Paraíba Alimentos',  '55.555.555/0001-05', 'DISTRIBUIDOR', '(12) 3653-5005', 'doacao@paraibaalimentos.com.br','Rua das Indústrias, 90 - Caçapava/SP'),
(6,  'Hiper Serra Azul',                 '66.666.666/0001-06', 'SUPERMERCADO', '(12) 3934-6006', 'rh@hiperserraazul.com.br',      'Av. Cidade Jardim, 2300 - São José dos Campos/SP'),
(7,  'Frigorífico e Distribuidora Litoral','77.777.777/0001-07','DISTRIBUIDOR', '(12) 3887-7007', 'contato@frigolitoral.com.br',   'Estrada do Imperador, 15 - Caraguatatuba/SP'),
(8,  'Supermercado Vila Ema',            '88.888.888/0001-08', 'SUPERMERCADO', '(12) 3922-8008', 'gerencia@superema.com.br',      'Rua Paulo Setúbal, 300 - São José dos Campos/SP'),
(9,  'HortiVale Distribuidora',          '99.999.999/0001-09', 'DISTRIBUIDOR', '(12) 3946-9009', 'pedidos@hortivale.com.br',      'Ceasa Vale, Box 12 - São José dos Campos/SP'),
(10, 'Mercado Pinda Center',             '10.101.010/0001-10', 'SUPERMERCADO', '(12) 3642-1010', 'contato@pindacenter.com.br',    'Av. Nossa Senhora do Bom Sucesso, 700 - Pindamonhangaba/SP');



-- O alimento 12 (café) nunca teve lote nem foi pedido
-- O alimento 13 (farinha) foi pedido, mas nunca teve lote ofertado
INSERT INTO ALIMENTO (ID_ALIMENTO, NOME, DESCRICAO, CATEGORIA, UNIDADE) VALUES
(1,  'Arroz branco',            'Arroz agulhinha tipo 1',             'GRAOS',       'KG'),
(2,  'Feijão carioca',          'Feijão carioca tipo 1',              'GRAOS',       'KG'),
(3,  'Macarrão espaguete',      'Massa de sêmola, pacote 500 g',      'MERCEARIA',   'PCT'),
(4,  'Óleo de soja',            'Óleo de soja refinado',              'MERCEARIA',   'L'),
(5,  'Leite UHT integral',      'Leite longa vida, caixa 1 L',        'LATICINIOS',  'L'),
(6,  'Iogurte natural',         'Iogurte natural, pote 170 g',        'LATICINIOS',  'UN'),
(7,  'Queijo muçarela',         'Queijo muçarela fatiado',            'LATICINIOS',  'KG'),
(8,  'Pão de forma',            'Pão de forma tradicional 500 g',     'PANIFICACAO', 'PCT'),
(9,  'Banana prata',            'Banana prata in natura',             'HORTIFRUTI',  'KG'),
(10, 'Tomate',                  'Tomate salada in natura',            'HORTIFRUTI',  'KG'),
(11, 'Peito de frango',         'Peito de frango congelado',          'CARNES',      'KG'),
(12, 'Café torrado e moído',    'Café tradicional, pacote 500 g',     'MERCEARIA',   'PCT'),
(13, 'Farinha de trigo',        'Farinha de trigo tipo 1',            'MERCEARIA',   'KG');



-- O mesmo alimento pode ter lotes com validades diferentes (ex.: leite, lotes 5 e 6)
-- Lote 13: vencido (validade 30/11/2026) -> não pode ser ofertado
-- Lote 14: impróprio para consumo (embalagem danificada) -> não pode ser ofertado
-- Hortifrúti não tem data de fabricação (NULL)
INSERT INTO LOTE (ID_LOTE, QTD_TOTAL, DATA_FABRICACAO, DATA_VALIDADE, APTO_CONSUMO, ID_ALIMENTO) VALUES
(1,  200.00, '2026-09-01', '2027-09-01', TRUE,  1),
(2,  150.00, '2026-08-15', '2027-02-15', TRUE,  2),
(3,   80.00, '2026-07-10', '2027-01-10', TRUE,  3),
(4,   60.00, '2026-06-01', '2027-06-01', TRUE,  4),
(5,  120.00, '2026-10-20', '2027-01-20', TRUE,  5),
(6,   90.00, '2026-11-01', '2027-02-01', TRUE,  5),
(7,   50.00, '2026-11-28', '2026-12-12', TRUE,  6),
(8,   25.00, '2026-11-20', '2026-12-20', TRUE,  7),
(9,   40.00, '2026-12-01', '2026-12-10', TRUE,  8),
(10, 100.00, NULL,         '2026-12-14', TRUE,  9),
(11,  70.00, NULL,         '2026-12-13', TRUE,  10),
(12,  60.00, '2026-11-15', '2027-02-15', TRUE,  11),
(13,  30.00, '2026-11-10', '2026-11-30', TRUE,  6),
(14,  45.00, '2026-08-01', '2027-08-01', FALSE, 1),
(15, 110.00, '2026-10-01', '2027-04-01', TRUE,  2),
(16, 100.00, '2026-09-20', '2027-03-20', TRUE,  3),
(17,  80.00, '2026-07-01', '2027-07-01', TRUE,  4),
(18, 150.00, '2026-10-05', '2027-10-05', TRUE,  1),
(19,  40.00, NULL,         '2026-12-08', TRUE,  10);



-- ENCERRADA  = doação já retirada
-- RESERVADA  = doação confirmada, aguardando retirada
-- DISPONIVEL = sem doação ativa (algumas voltaram a ficar disponíveis após cancelamento)
-- CANCELADA  = cancelada pelo doador
INSERT INTO OFERTA (ID_OFERTA, DATA_CADASTRO, STATUS_OFERTA, ID_DOADOR) VALUES
(1,  '2026-11-03', 'ENCERRADA',  1),
(2,  '2026-11-10', 'ENCERRADA',  3),
(3,  '2026-11-18', 'RESERVADA',  2),
(4,  '2026-11-22', 'RESERVADA',  5),
(5,  '2026-11-25', 'CANCELADA',  4),
(6,  '2026-11-28', 'DISPONIVEL', 6),
(7,  '2026-12-01', 'DISPONIVEL', 7),
(8,  '2026-12-02', 'RESERVADA',  1),
(9,  '2026-12-03', 'DISPONIVEL', 9),
(10, '2026-12-04', 'ENCERRADA',  8),
(11, '2026-12-05', 'RESERVADA',  3),
(12, '2026-12-05', 'DISPONIVEL', 5);



-- Cada item aponta para um lote; a soma ofertada de um lote não passa de QTD_TOTAL
-- (ex.: lote 1 = 200 kg; ofertados 80 + 60 = 140 kg)
INSERT INTO ITEM_OFERTA (ID_ITEM_OFERTA, QTD_OFERTADA, ID_OFERTA, ID_LOTE) VALUES
(1,   80.00, 1,  1),
(2,   20.00, 1,  4),
(3,   60.00, 2,  2),
(4,   40.00, 2,  3),
(5,   50.00, 3,  5),
(6,   10.00, 3,  8),
(7,   50.00, 4,  15),
(8,   40.00, 4,  16),
(9,   30.00, 5,  19),
(10,  50.00, 6,  17),
(11, 100.00, 6,  18),
(12,  40.00, 7,  12),
(13,  60.00, 8,  6),
(14,  30.00, 8,  7),
(15,  60.00, 8,  1),
(16,  70.00, 9,  10),
(17,  50.00, 9,  11),
(18,  25.00, 10, 9),
(19,  50.00, 11, 2),
(20,  30.00, 11, 3),
(21,  40.00, 12, 15),
(22,  50.00, 12, 16);



-- Centrais 7 a 10 ainda não receberam doações; 8 a 10 não têm instituições vinculadas
INSERT INTO CENTRAL (ID_CENTRAL, NOME, CNPJ, TELEFONE, EMAIL, ENDERECO, CAPACIDADE_ARM) VALUES
(1,  'Central SJC Centro',          '12.000.001/0001-01', '(12) 3909-0001', 'centro@redealimenta.org.br',   'Rua Sete de Setembro, 200 - São José dos Campos/SP', 5000.00),
(2,  'Central SJC Zona Sul',        '12.000.002/0001-02', '(12) 3909-0002', 'zonasul@redealimenta.org.br',  'Av. Cidade Jardim, 4100 - São José dos Campos/SP',   3500.00),
(3,  'Central Jacareí',             '12.000.003/0001-03', '(12) 3959-0003', 'jacarei@redealimenta.org.br',  'Rua XV de Novembro, 88 - Jacareí/SP',                4000.00),
(4,  'Central Taubaté',             '12.000.004/0001-04', '(12) 3629-0004', 'taubate@redealimenta.org.br',  'Av. Charles Schnneider, 1500 - Taubaté/SP',          4500.00),
(5,  'Central Caçapava',            '12.000.005/0001-05', '(12) 3659-0005', 'cacapava@redealimenta.org.br', 'Rua Capitão Carlos de Moura, 60 - Caçapava/SP',      2000.00),
(6,  'Central Pindamonhangaba',     '12.000.006/0001-06', '(12) 3649-0006', 'pinda@redealimenta.org.br',    'Rua Deputado Claro César, 300 - Pindamonhangaba/SP', 2500.00),
(7,  'Central SJC Zona Norte',      '12.000.007/0001-07', '(12) 3909-0007', 'zonanorte@redealimenta.org.br','Av. Rui Barbosa, 1900 - São José dos Campos/SP',     3000.00),
(8,  'Central Guaratinguetá',       '12.000.008/0001-08', '(12) 3139-0008', 'guara@redealimenta.org.br',    'Av. Presidente Vargas, 500 - Guaratinguetá/SP',      1800.00),
(9,  'Central Lorena',              '12.000.009/0001-09', '(12) 3159-0009', 'lorena@redealimenta.org.br',   'Rua Dr. Rodrigues de Azevedo, 120 - Lorena/SP',      1500.00),
(10, 'Central Campos do Jordão',    '12.000.010/0001-10', '(12) 3669-0010', 'cjordao@redealimenta.org.br',  'Av. Januário Miráglia, 900 - Campos do Jordão/SP',   1200.00);



-- A instituição 11 ainda não fez pedidos nem recebeu doações
INSERT INTO INSTITUICAO (ID_INSTITUICAO, NOME, CNPJ, TIPO, TELEFONE, EMAIL, ENDERECO, ID_CENTRAL) VALUES
(1,  'Lar São Vicente',                  '30.000.001/0001-01', 'ASILO',               '(12) 3921-1101', 'lar.saovicente@ong.org.br',    'Rua Humaitá, 150 - São José dos Campos/SP',   1),
(2,  'Creche Sementinha',                '30.000.002/0001-02', 'CRECHE',              '(12) 3931-1102', 'sementinha@creche.org.br',     'Rua das Acácias, 42 - São José dos Campos/SP', 2),
(3,  'Associação Mãos Solidárias',       '30.000.003/0001-03', 'ONG',                 '(12) 3941-1103', 'maos@solidarias.org.br',       'Rua Vilaça, 610 - São José dos Campos/SP',    1),
(4,  'Abrigo Casa de Acolhida',          '30.000.004/0001-04', 'ABRIGO',              '(12) 3951-1104', 'acolhida@abrigo.org.br',       'Rua Antônio Afonso, 77 - Jacareí/SP',         3),
(5,  'Banco de Alimentos de Jacareí',    '30.000.005/0001-05', 'BANCO_DE_ALIMENTOS',  '(12) 3952-1105', 'banco@alimentosjacarei.org.br','Av. Siqueira Campos, 1300 - Jacareí/SP',      3),
(6,  'Projeto Prato Cheio',              '30.000.006/0001-06', 'ONG',                 '(12) 3622-1106', 'pratocheio@ong.org.br',        'Rua Visconde do Rio Branco, 20 - Taubaté/SP', 4),
(7,  'Casa do Idoso de Taubaté',         '30.000.007/0001-07', 'ASILO',               '(12) 3623-1107', 'casadoidoso@ong.org.br',       'Rua Dr. Pedro Costa, 315 - Taubaté/SP',       4),
(8,  'Creche Recanto Feliz',             '30.000.008/0001-08', 'CRECHE',              '(12) 3654-1108', 'recantofeliz@creche.org.br',   'Rua Sete de Setembro, 95 - Caçapava/SP',      5),
(9,  'Cozinha Solidária Zona Sul',       '30.000.009/0001-09', 'COZINHA_COMUNITARIA', '(12) 3932-1109', 'cozinha.zs@ong.org.br',        'Rua Serimbura, 400 - São José dos Campos/SP', 2),
(10, 'Abrigo Esperança',                 '30.000.010/0001-10', 'ABRIGO',              '(12) 3643-1110', 'esperanca@abrigo.org.br',      'Rua Major José dos Santos, 18 - Pindamonhangaba/SP', 6),
(11, 'Instituto Vida Nova',              '30.000.011/0001-11', 'ONG',                 '(12) 3933-1111', 'vidanova@instituto.org.br',    'Av. São João, 2100 - São José dos Campos/SP', 7);



-- Data de referência dos dados: 06/12/2026
-- RETIRADA:   doações 1, 2 e 11 (retirada integral, dentro do prazo)
-- CONFIRMADA: doações 3, 4, 6 e 7 (a 4 está com o prazo vencido e ainda não foi retirada)
-- CANCELADA:  doações 5, 8, 9 e 10
-- A central da doação é a central à qual a instituição está vinculada
INSERT INTO DOACAO (ID_DOACAO, DATA_RECEBIMENTO, STATUS_DOACAO, DATA_LIMITE, DATA_RETIRADA, ID_CENTRAL, ID_OFERTA, ID_INSTITUICAO) VALUES
(1,  '2026-11-04', 'RETIRADA',   '2026-11-08', '2026-11-06', 1, 1,  1),
(2,  '2026-11-11', 'RETIRADA',   '2026-11-15', '2026-11-14', 3, 2,  4),
(3,  '2026-12-01', 'CONFIRMADA', '2026-12-08', NULL,         2, 3,  2),
(4,  '2026-11-23', 'CONFIRMADA', '2026-11-27', NULL,         3, 4,  5),
(5,  '2026-11-26', 'CANCELADA',  '2026-11-30', NULL,         4, 5,  6),
(6,  '2026-12-03', 'CONFIRMADA', '2026-12-07', NULL,         1, 8,  3),
(7,  '2026-12-05', 'CONFIRMADA', '2026-12-09', NULL,         2, 11, 9),
(8,  '2026-11-29', 'CANCELADA',  '2026-12-03', NULL,         4, 6,  7),
(9,  '2026-12-02', 'CANCELADA',  '2026-12-05', NULL,         6, 7,  10),
(10, '2026-11-10', 'CANCELADA',  '2026-11-12', NULL,         5, 2,  8),
(11, '2026-12-04', 'RETIRADA',   '2026-12-06', '2026-12-05', 5, 10, 8);



-- Toda doação passa por CONFIRMACAO e RESERVA; depois termina em RETIRADA ou CANCELAMENTO
INSERT INTO HISTORICO_DOACAO (ID_HISTORICO, DATA_HORA, ETAPA, OBSERVACAO, ID_DOACAO) VALUES
(1,  '2026-11-04 09:00:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 1),
(2,  '2026-11-04 09:05:00', 'RESERVA',      'Quantidade reservada para a instituição',       1),
(3,  '2026-11-06 14:30:00', 'RETIRADA',     'Retirada integral pela instituição',            1),
(4,  '2026-11-11 10:00:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 2),
(5,  '2026-11-11 10:10:00', 'RESERVA',      'Quantidade reservada para a instituição',       2),
(6,  '2026-11-14 16:00:00', 'RETIRADA',     'Retirada integral pela instituição',            2),
(7,  '2026-12-01 08:30:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 3),
(8,  '2026-12-01 08:35:00', 'RESERVA',      'Quantidade reservada para a instituição',       3),
(9,  '2026-11-23 11:00:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 4),
(10, '2026-11-23 11:15:00', 'RESERVA',      'Quantidade reservada para a instituição',       4),
(11, '2026-11-26 09:20:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 5),
(12, '2026-11-26 09:25:00', 'RESERVA',      'Quantidade reservada para a instituição',       5),
(13, '2026-11-27 17:00:00', 'CANCELAMENTO', 'Oferta cancelada pelo doador',                  5),
(14, '2026-12-03 13:00:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 6),
(15, '2026-12-03 13:05:00', 'RESERVA',      'Quantidade reservada para a instituição',       6),
(16, '2026-12-05 15:40:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 7),
(17, '2026-12-05 15:45:00', 'RESERVA',      'Quantidade reservada para a instituição',       7),
(18, '2026-11-29 10:00:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 8),
(19, '2026-11-29 10:05:00', 'RESERVA',      'Quantidade reservada para a instituição',       8),
(20, '2026-12-04 08:00:00', 'CANCELAMENTO', 'Prazo expirado sem retirada; oferta liberada',  8),
(21, '2026-12-02 14:00:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 9),
(22, '2026-12-02 14:10:00', 'RESERVA',      'Quantidade reservada para a instituição',       9),
(23, '2026-12-06 08:00:00', 'CANCELAMENTO', 'Prazo expirado sem retirada; oferta liberada',  9),
(24, '2026-11-10 09:00:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 10),
(25, '2026-11-10 09:05:00', 'RESERVA',      'Quantidade reservada para a instituição',       10),
(26, '2026-11-10 18:00:00', 'CANCELAMENTO', 'Instituição sem transporte para a retirada',    10),
(27, '2026-12-04 10:30:00', 'CONFIRMACAO',  'Doação confirmada pelo doador',                 11),
(28, '2026-12-04 10:35:00', 'RESERVA',      'Quantidade reservada para a instituição',       11),
(29, '2026-12-05 11:00:00', 'RETIRADA',     'Retirada integral pela instituição',            11);



INSERT INTO PEDIDO (ID_PEDIDO, DATA_SOLICITADA, STATUS_PEDIDO, ID_INSTITUICAO) VALUES
(1,  '2026-11-01', 'ATENDIDO',  1),
(2,  '2026-11-05', 'ATENDIDO',  4),
(3,  '2026-11-15', 'ABERTO',    2),
(4,  '2026-11-20', 'ABERTO',    5),
(5,  '2026-11-24', 'CANCELADO', 6),
(6,  '2026-11-27', 'ABERTO',    7),
(7,  '2026-12-01', 'ABERTO',    3),
(8,  '2026-12-02', 'ABERTO',    9),
(9,  '2026-12-03', 'ATENDIDO',  8),
(10, '2026-12-04', 'ABERTO',    10),
(11, '2026-12-05', 'ABERTO',    1),
(12, '2026-12-05', 'ABERTO',    3);



-- Farinha de trigo (13) é pedida, mas não há lote dela; café (12) nunca é pedido
INSERT INTO ITEM_PEDIDO (ID_ITEM_PEDIDO, QTD_SOLICITADA, ID_ALIMENTO, ID_PEDIDO) VALUES
(1,  50.00, 1,  1),
(2,  15.00, 4,  1),
(3,  40.00, 2,  2),
(4,  30.00, 3,  2),
(5,  40.00, 5,  3),
(6,   5.00, 7,  3),
(7,  20.00, 13, 3),
(8,  60.00, 2,  4),
(9,  30.00, 3,  4),
(10, 20.00, 10, 5),
(11, 20.00, 4,  6),
(12, 80.00, 1,  6),
(13, 50.00, 5,  7),
(14, 20.00, 6,  7),
(15, 30.00, 2,  8),
(16, 20.00, 3,  8),
(17, 20.00, 8,  9),
(18, 30.00, 11, 10),
(19, 40.00, 1,  10),
(20, 30.00, 9,  11),
(21, 25.00, 10, 11),
(22, 15.00, 13, 11),
(23, 15.00, 6,  12),
(24, 30.00, 5,  12),
(25, 10.00, 11, 12);
