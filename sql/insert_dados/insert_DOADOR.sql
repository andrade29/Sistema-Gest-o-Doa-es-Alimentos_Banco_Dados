USE doacoes_alimentos;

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