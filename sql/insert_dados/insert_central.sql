USE doacoes_alimentos;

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