
DROP DATABASE IF EXISTS clinica_ocupacional_monali;

CREATE DATABASE IF NOT EXISTS clinica_ocupacional_monali;

USE clinica_ocupacional_monali;


CREATE TABLE Empresa (
    Id_Empresa INT AUTO_INCREMENT PRIMARY KEY,
    Razao_Social VARCHAR(150) NOT NULL,
    Nome_Empresa VARCHAR(120),
    cnpj CHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(120),
    endereco VARCHAR(200)
);


CREATE TABLE Tipo_Exame (
    Id_Tipo_Exame INT AUTO_INCREMENT PRIMARY KEY,
    nome_exame VARCHAR(100) NOT NULL,
    categoria_exame VARCHAR(50) NOT NULL,
    prazo_validade_dias INT,
    valor DECIMAL(10,2),
    descricao VARCHAR(255)
);


CREATE TABLE Paciente (
    Id_Paciente INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(150) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(120) UNIQUE,
    cargo VARCHAR(100) NOT NULL,
    setor VARCHAR(100),
    observacoes TEXT,
    restricoes TEXT
);


CREATE TABLE Atendimento (
    Id_Atendimento INT AUTO_INCREMENT PRIMARY KEY,
    data_atendimento DATETIME NOT NULL,
    tipo_atendimento VARCHAR(50) NOT NULL,
    queixa_principal TEXT,
    observacoes TEXT
);


CREATE TABLE Profissional (
    Id_Profissional INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(150) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    registro_profissional VARCHAR(30),
    especialidade VARCHAR(100),
    telefone VARCHAR(20),
    email VARCHAR(120) UNIQUE,
    Id_Empresa INT,
    FOREIGN KEY (Id_Empresa) REFERENCES Empresa(Id_Empresa)
);


CREATE TABLE ASO (
    Id_ASO INT AUTO_INCREMENT PRIMARY KEY,
    tipo_aso VARCHAR(50) NOT NULL,
    data_emissao DATE NOT NULL,
    Id_Paciente INT,
    FOREIGN KEY (Id_Paciente) REFERENCES Paciente(Id_Paciente)
);


CREATE TABLE Agendamento (
    Id_Agendamento INT AUTO_INCREMENT PRIMARY KEY,
    data_pagamento DATE NOT NULL,
    hora_agendamento TIME NOT NULL,
    tipo_atendimento VARCHAR(50) NOT NULL,
    status_agendamento VARCHAR(30) DEFAULT 'Pendente',
    Id_Profissional INT,
    FOREIGN KEY (Id_Profissional) REFERENCES Profissional(Id_Profissional)
);


CREATE TABLE Exame_Realizado (
    Id_Exame_Realizado INT AUTO_INCREMENT PRIMARY KEY,
    data_exame DATETIME NOT NULL,
    resultado VARCHAR(100),
    status_exame ENUM('Pendente', 'Realizado', 'Cancelado') DEFAULT 'Pendente',
    observacao TEXT,
    Id_ASO INT,
    FOREIGN KEY (Id_ASO) REFERENCES ASO(Id_ASO)
);


-- Tabelas de ligação (relações N:N). Estavam na versão anterior do
-- projeto e são citadas nos slides; se não quiser usá-las, apague este
-- bloco e as consultas/transações que citam Realiza, Refere_Se e Gera.
CREATE TABLE Realiza (
    Id_Agendamento INT,
    Id_Paciente INT,
    PRIMARY KEY (Id_Agendamento, Id_Paciente),
    FOREIGN KEY (Id_Agendamento) REFERENCES Agendamento(Id_Agendamento),
    FOREIGN KEY (Id_Paciente) REFERENCES Paciente(Id_Paciente)
);


CREATE TABLE Refere_Se (
    Id_Tipo_Exame INT,
    Id_Agendamento INT,
    PRIMARY KEY (Id_Tipo_Exame, Id_Agendamento),
    FOREIGN KEY (Id_Tipo_Exame) REFERENCES Tipo_Exame(Id_Tipo_Exame),
    FOREIGN KEY (Id_Agendamento) REFERENCES Agendamento(Id_Agendamento)
);


CREATE TABLE Gera (
    Id_Agendamento INT,
    Id_Atendimento INT,
    PRIMARY KEY (Id_Agendamento, Id_Atendimento),
    FOREIGN KEY (Id_Agendamento) REFERENCES Agendamento(Id_Agendamento),
    FOREIGN KEY (Id_Atendimento) REFERENCES Atendimento(Id_Atendimento)
);




-- =====================================================================
-- 2) DML - INSERÇÃO, ATUALIZAÇÃO E EXCLUSÃO DE DADOS
-- =====================================================================


INSERT INTO Empresa (Razao_Social, Nome_Empresa, cnpj, telefone, email, endereco) VALUES
('Saude Ocupacional Ltda', 'MedWork', '12345678000199', '11999998888', 'contato@medwork.com', 'Rua A, 100'),
('Medicina e Segurança do Trabalho Ltda', 'SafeWork', '12345678000200', '11999999999', 'contato@SafeWork.com', 'Rua B, 101'),
('Serviços Médicos Laborais Ltda', 'LaborMed', '12345678000201', '11999991111', 'contato@LaborMed.com', 'Rua C, 102'),
('Gestão em Saúde e Prevenção Ltda', 'PrevCare', '12345678000202', '11999992222', 'contato@PrevCare.com', 'Rua D, 103'),
('Clínica de Medicina do Trabalho Ltda', 'VitalMed', '12345678000203', '11999993333', 'contato@VitalMed.com', 'Rua E, 104'),
('Assessoria em Saúde e Segurança Ltda', 'ProSafe', '12345678000204', '11999994444', 'contato@ProfSafe.com', 'Rua F, 105'),
('Exames Ocupacionais e Clínicos Ltda', 'CheckWork', '12345678000205', '11999995555', 'contato@CheckWork.com', 'Rua G, 106'),
('Medicina Preventiva e Laboral Ltda', 'ActiMed', '12345678000206', '11999996666', 'contato@ActiMed.com', 'Rua H, 107'),
('Saúde Corporativa e Engenharia Ltda', 'CorpHealth', '12345678000207', '11999997777', 'contato@CorpHealth.com', 'Rua I, 108'),
('Centro Médico do Trabalhador Ltda', 'WorkCare', '12345678000208', '11999998888', 'contato@WorCare.com', 'Rua J, 109'),
('Soluções em Medicina Laboral Ltda', 'NexMed', '12345678000209', '11999991010', 'contato@Chec.com', 'Rua K, 110');


INSERT INTO Paciente (nome_completo, cpf, data_nascimento, telefone, email, cargo, setor) VALUES
('Carlos Silva', '12345678901', '1990-05-15', '11988887777', 'carlos@email.com', 'Analista de Sistemas', 'TI'),
('Monyke Araujo', '12345678902', '2010-02-11', '11988888888', 'monyke@email.com', 'Médico Examinador', 'Medicina do Trabalho'),
('Lidia Eliana', '12345678903', '2009-04-23', '11988881111', 'lidia@email.com', 'Enfermeiro do Trabalho', 'Enfermagem'),
('Laura N', '12345678904', '2010-01-21', '11988882222', 'laura@email.com', 'Técnico em Enfermagem do Trabalho', 'Enfermagem'),
('Livia Vitoria', '12345678905', '2010-05-09', '11988883333', 'livia@email.com', 'Fonoaudiólogo', 'Exames Complementares'),
('José Pereira', '12345678906', '1991-04-25', '11988884444', 'jose@email.com', 'Técnico em Radiologia', 'Exames Complementares'),
('Lorena Nascimento', '12345678907', '2012-02-27', '11988885555', 'lorena@email.com', 'Biomédico', 'Exames Complementares'),
('Rafaela Oliveira', '12345678908', '2000-05-15', '11988886666', 'rafaela@email.com', 'Auxiliar de Coleta Laboratorial', 'Exames Complementares'),
('Jesica Cristina', '12345678909', '1990-07-19', '11988889999', 'jesica@email.com', 'Engenheiro de Segurança do Trabalho', 'Segurança do Trabalho'),
('Clara Souza', '12345678910', '1993-09-23', '11988881010', 'clara@email.com', 'Gerente Administrativo', 'Administrativo');


INSERT INTO Tipo_Exame (nome_exame, categoria_exame, prazo_validade_dias, valor, descricao) VALUES
('Exame Clínico', 'Clínico', 365, 80.00, 'Avaliação médica ocupacional'),
('Audiometria', 'Complementar', 365, 60.00, 'Avaliação da audição'),
('Hemograma Completo', 'Laboratorial', 180, 35.00, 'Exame de sangue'),
('Raio-X de Tórax', 'Imagem', 365, 90.00, 'Imagem do tórax'),
('Eletrocardiograma', 'Cardiológico', 365, 70.00, 'Avaliação da atividade do coração'),
('Acuidade Visual', 'Complementar', 365, 45.00, 'Avaliação da visão');


INSERT INTO Profissional (nome_completo, cpf, registro_profissional, especialidade, telefone, email, Id_Empresa) VALUES
('Helena Souza', '11122233301', 'CRM-SP 100200', 'Medicina do Trabalho', '11977001001', 'helena@clinica.com', 1),
('Marcos Lima', '11122233302', 'COREN-SP 300400', 'Enfermagem do Trabalho', '11977001002', 'marcos@clinica.com', 1),
('Patrícia Gomes', '11122233303', 'CRFa 5678', 'Fonoaudiologia', '11977001003', 'patricia@clinica.com', 2),
('Paulo Ramos', '11122233304', 'CRBM 9012', 'Biomedicina', '11977001004', 'paulo@clinica.com', 2),
('Eduardo Costa', '11122233305', 'CRM-SP 100300', 'Cardiologia', '11977001005', 'eduardo@clinica.com', 3);


INSERT INTO Atendimento (data_atendimento, tipo_atendimento, queixa_principal, observacoes) VALUES
('2026-11-03 08:30:00', 'Admissional', 'Nenhuma queixa', 'Paciente apto'),
('2026-11-05 09:15:00', 'Periódico', 'Dor lombar leve', 'Orientado quanto à postura'),
('2026-11-10 10:00:00', 'Periódico', 'Dificuldade de audição', 'Encaminhado para audiometria'),
('2026-11-12 14:00:00', 'Demissional', 'Nenhuma queixa', 'Sem restrições'),
('2026-11-18 11:30:00', 'Retorno ao Trabalho', 'Cansaço frequente', 'Avaliação clínica completa'),
('2026-11-25 15:45:00', 'Mudança de Função', 'Nenhuma queixa', 'Apto para a nova função');


INSERT INTO ASO (tipo_aso, data_emissao, Id_Paciente) VALUES
('Admissional', '2026-11-03', 1),
('Periódico', '2026-11-05', 6),
('Periódico', '2026-11-10', 8),
('Demissional', '2026-11-12', 9),
('Retorno ao Trabalho', '2026-11-18', 10),
('Mudança de Função', '2026-11-25', 1);


INSERT INTO Agendamento (data_pagamento, hora_agendamento, tipo_atendimento, status_agendamento, Id_Profissional) VALUES
('2026-11-03', '08:30:00', 'Admissional', 'Realizado', 1),
('2026-11-05', '09:15:00', 'Periódico', 'Realizado', 1),
('2026-11-10', '10:00:00', 'Periódico', 'Realizado', 3),
('2026-11-12', '14:00:00', 'Demissional', 'Realizado', 2),
('2026-11-18', '11:30:00', 'Retorno ao Trabalho', 'Realizado', 1),
('2026-11-25', '15:45:00', 'Mudança de Função', 'Realizado', 5),
('2026-12-10', '08:00:00', 'Admissional', 'Pendente', 1),
('2026-12-11', '09:00:00', 'Periódico', 'Pendente', 2),
('2026-12-15', '13:30:00', 'Periódico', 'Cancelado', 3);


INSERT INTO Exame_Realizado (data_exame, resultado, status_exame, observacao, Id_ASO) VALUES
('2026-11-03 08:45:00', 'Normal', 'Realizado', 'Sem alterações', 1),
('2026-11-03 09:10:00', 'Normal', 'Realizado', 'Valores dentro da referência', 1),
('2026-11-05 09:30:00', 'Normal', 'Realizado', NULL, 2),
('2026-11-05 10:00:00', 'Sem alterações', 'Realizado', 'Radiografia sem achados', 2),
('2026-11-10 10:20:00', 'Perda leve', 'Realizado', 'Acompanhamento recomendado', 3),
('2026-11-12 14:15:00', 'Normal', 'Realizado', NULL, 4),
('2026-11-18 11:45:00', 'Normal', 'Realizado', NULL, 5),
('2026-11-25 16:00:00', 'Normal', 'Realizado', 'Apto para a função', 6),
('2026-12-01 08:00:00', NULL, 'Pendente', 'Aguardando coleta', 5),
('2026-12-02 09:00:00', NULL, 'Cancelado', 'Paciente não compareceu', 3);


INSERT INTO Realiza (Id_Agendamento, Id_Paciente) VALUES
(1, 1), (2, 6), (3, 8), (4, 9), (5, 10), (6, 1), (7, 2), (8, 3), (9, 4);


INSERT INTO Refere_Se (Id_Tipo_Exame, Id_Agendamento) VALUES
(1, 1), (3, 1), (1, 2), (4, 2), (2, 3), (1, 4), (1, 5), (5, 6), (1, 7), (3, 7), (1, 8), (2, 9);


INSERT INTO Gera (Id_Agendamento, Id_Atendimento) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6);


-- UPDATE: atualizar o telefone de um paciente
UPDATE Paciente
SET telefone = '11977776666'
WHERE cpf = '12345678901';


-- UPDATE: reajuste de 10% nos exames laboratoriais
UPDATE Tipo_Exame
SET valor = valor * 1.10
WHERE categoria_exame = 'Laboratorial';


-- UPDATE: marcar como realizado um agendamento pendente
UPDATE Agendamento
SET status_agendamento = 'Realizado'
WHERE Id_Agendamento = 7;


-- Exames cancelados antes da exclusão
SELECT * FROM Exame_Realizado WHERE status_exame = 'Cancelado';


-- DELETE: remover exames cancelados
DELETE FROM Exame_Realizado
WHERE status_exame = 'Cancelado';




-- =====================================================================
-- 3) DQL - CONSULTAS (SELECT)
-- =====================================================================


-- ---------- 3.1 Consultas básicas ----------


-- Todos os pacientes
SELECT * FROM Paciente;


SELECT nome_completo AS Nome, cargo AS Cargo, setor AS Setor
FROM Paciente;


-- Valores sem repetição
SELECT DISTINCT setor AS Setores
FROM Paciente;


-- ---------- 3.2 Filtros com WHERE ----------


SELECT nome_completo, cargo
FROM Paciente
WHERE setor = 'Enfermagem';

SELECT nome_completo, cargo, setor
FROM Paciente
WHERE setor = 'Exames Complementares' AND cargo = 'Biomédico';

SELECT nome_completo, setor
FROM Paciente
WHERE setor = 'TI' OR setor = 'Administrativo';

SELECT nome_completo, data_nascimento
FROM Paciente
WHERE data_nascimento BETWEEN '1990-01-01' AND '1999-12-31';


SELECT nome_completo, setor
FROM Paciente
WHERE setor IN ('Enfermagem', 'Segurança do Trabalho', 'TI');


SELECT nome_completo
FROM Paciente
WHERE nome_completo LIKE 'L%';


SELECT nome_completo, cargo
FROM Paciente
WHERE cargo LIKE '%Enfermagem%';


SELECT nome_completo
FROM Paciente
WHERE restricoes IS NULL;


SELECT Id_Exame_Realizado, status_exame, resultado
FROM Exame_Realizado
WHERE resultado IS NOT NULL;



SELECT nome_completo, setor
FROM Paciente
WHERE NOT setor = 'Enfermagem';


-- ---------- 3.3 Ordenação e limite ----------


SELECT nome_completo, data_nascimento
FROM Paciente
ORDER BY data_nascimento DESC;


SELECT nome_exame, valor
FROM Tipo_Exame
ORDER BY valor DESC
LIMIT 3;


SELECT setor, nome_completo
FROM Paciente
ORDER BY setor ASC, nome_completo ASC;


-- ---------- 3.4 Funções de agregação ----------


SELECT COUNT(*) AS Total_Pacientes
FROM Paciente;


SELECT AVG(valor) AS Media_Valores
FROM Tipo_Exame;


SELECT SUM(valor) AS Total_Exames
FROM Tipo_Exame;


SELECT MAX(valor) AS Maior_Valor
FROM Tipo_Exame;


SELECT MIN(valor) AS Menor_Valor
FROM Tipo_Exame;


-- Resumo em uma única consulta
SELECT COUNT(*) AS Qtd_Exames,
       ROUND(AVG(valor), 2) AS Media,
       MIN(valor) AS Menor,
       MAX(valor) AS Maior,
       SUM(valor) AS Soma
FROM Tipo_Exame;


-- ---------- 3.5 GROUP BY e HAVING ----------


SELECT setor, COUNT(*) AS Total_Pacientes
FROM Paciente
GROUP BY setor
ORDER BY Total_Pacientes DESC;


SELECT setor, COUNT(*) AS Total_Pacientes
FROM Paciente
GROUP BY setor
HAVING COUNT(*) >= 2;


SELECT categoria_exame, ROUND(AVG(valor), 2) AS Valor_Medio
FROM Tipo_Exame
GROUP BY categoria_exame;


SELECT status_agendamento, COUNT(*) AS Total
FROM Agendamento
GROUP BY status_agendamento;


SELECT status_exame, COUNT(*) AS Total
FROM Exame_Realizado
GROUP BY status_exame;


SELECT tipo_aso, COUNT(*) AS Total
FROM ASO
GROUP BY tipo_aso;


-- ---------- 3.6 Funções de texto, data e condicionais ----------


SELECT UPPER(nome_completo) AS Nome_Maiusculo
FROM Paciente;


SELECT LOWER(email) AS Email_Minusculo
FROM Paciente;


SELECT CONCAT(nome_completo, ' - ', cargo) AS Paciente_Cargo
FROM Paciente;


SELECT nome_completo, LENGTH(nome_completo) AS Tamanho_Nome
FROM Paciente;


SELECT NOW() AS Data_Atual;


SELECT CURDATE() AS Data_De_Hoje;



SELECT nome_completo,
       TIMESTAMPDIFF(YEAR, data_nascimento, CURDATE()) AS Idade
FROM Paciente
ORDER BY Idade DESC;


SELECT tipo_aso, DATE_FORMAT(data_emissao, '%d/%m/%Y') AS Data_Emissao
FROM ASO;



SELECT Id_ASO, tipo_aso, DATEDIFF(CURDATE(), data_emissao) AS Dias_Desde_Emissao
FROM ASO;


SELECT nome_exame, valor,
       CASE
           WHEN valor >= 80 THEN 'Alto'
           WHEN valor >= 50 THEN 'Médio'
           ELSE 'Baixo'
       END AS Faixa_Preco
FROM Tipo_Exame;


-- ---------- 3.7 JOIN (consultas em mais de uma tabela) ----------



SELECT p.nome_completo AS Profissional, p.especialidade, e.Nome_Empresa AS Empresa
FROM Profissional p
INNER JOIN Empresa e ON p.Id_Empresa = e.Id_Empresa;

SELECT a.Id_ASO, a.tipo_aso, a.data_emissao, pa.nome_completo AS Paciente
FROM ASO a
INNER JOIN Paciente pa ON a.Id_Paciente = pa.Id_Paciente
ORDER BY a.data_emissao;


-- Exames realizados, com ASO e paciente (3 tabelas)
SELECT pa.nome_completo AS Paciente, a.tipo_aso, er.data_exame, er.resultado, er.status_exame
FROM Exame_Realizado er
INNER JOIN ASO a ON er.Id_ASO = a.Id_ASO
INNER JOIN Paciente pa ON a.Id_Paciente = pa.Id_Paciente
ORDER BY er.data_exame;


-- Agendamentos com o profissional responsável
SELECT ag.Id_Agendamento, ag.data_pagamento, ag.hora_agendamento,
       ag.tipo_atendimento, ag.status_agendamento, pr.nome_completo AS Profissional
FROM Agendamento ag
INNER JOIN Profissional pr ON ag.Id_Profissional = pr.Id_Profissional
ORDER BY ag.data_pagamento;


-- Agendamentos com o paciente (tabela Realiza)
SELECT ag.Id_Agendamento, ag.data_pagamento, pa.nome_completo AS Paciente, ag.status_agendamento
FROM Agendamento ag
INNER JOIN Realiza r ON ag.Id_Agendamento = r.Id_Agendamento
INNER JOIN Paciente pa ON r.Id_Paciente = pa.Id_Paciente;


-- Exames previstos em cada agendamento (tabela Refere_Se)
SELECT ag.Id_Agendamento, ag.data_pagamento, te.nome_exame, te.valor
FROM Agendamento ag
INNER JOIN Refere_Se rs ON ag.Id_Agendamento = rs.Id_Agendamento
INNER JOIN Tipo_Exame te ON rs.Id_Tipo_Exame = te.Id_Tipo_Exame
ORDER BY ag.Id_Agendamento;


-- Valor total de cada agendamento (soma dos exames previstos)
SELECT ag.Id_Agendamento, ag.data_pagamento, SUM(te.valor) AS Valor_Total
FROM Agendamento ag
INNER JOIN Refere_Se rs ON ag.Id_Agendamento = rs.Id_Agendamento
INNER JOIN Tipo_Exame te ON rs.Id_Tipo_Exame = te.Id_Tipo_Exame
GROUP BY ag.Id_Agendamento, ag.data_pagamento
ORDER BY Valor_Total DESC;


-- Lista de exames de cada agendamento em uma única linha
SELECT ag.Id_Agendamento, GROUP_CONCAT(te.nome_exame SEPARATOR ', ') AS Exames
FROM Agendamento ag
INNER JOIN Refere_Se rs ON ag.Id_Agendamento = rs.Id_Agendamento
INNER JOIN Tipo_Exame te ON rs.Id_Tipo_Exame = te.Id_Tipo_Exame
GROUP BY ag.Id_Agendamento;


-- Atendimentos gerados a partir de cada agendamento (tabela Gera)
SELECT ag.Id_Agendamento, ag.tipo_atendimento, atd.data_atendimento, atd.queixa_principal
FROM Agendamento ag
INNER JOIN Gera g ON ag.Id_Agendamento = g.Id_Agendamento
INNER JOIN Atendimento atd ON g.Id_Atendimento = atd.Id_Atendimento;


-- LEFT JOIN: todos os pacientes, mesmo os que não têm ASO
SELECT pa.nome_completo, a.tipo_aso, a.data_emissao
FROM Paciente pa
LEFT JOIN ASO a ON pa.Id_Paciente = a.Id_Paciente
ORDER BY pa.nome_completo;


-- LEFT JOIN + IS NULL: pacientes que ainda não possuem ASO
SELECT pa.nome_completo, pa.cargo
FROM Paciente pa
LEFT JOIN ASO a ON pa.Id_Paciente = a.Id_Paciente
WHERE a.Id_ASO IS NULL;


-- Quantidade de agendamentos por profissional (inclui quem não tem nenhum)
SELECT pr.nome_completo AS Profissional, COUNT(ag.Id_Agendamento) AS Total_Agendamentos
FROM Profissional pr
LEFT JOIN Agendamento ag ON pr.Id_Profissional = ag.Id_Profissional
GROUP BY pr.Id_Profissional, pr.nome_completo
ORDER BY Total_Agendamentos DESC;


-- Quantidade de profissionais por empresa
SELECT e.Nome_Empresa, COUNT(pr.Id_Profissional) AS Total_Profissionais
FROM Empresa e
LEFT JOIN Profissional pr ON e.Id_Empresa = pr.Id_Empresa
GROUP BY e.Id_Empresa, e.Nome_Empresa
HAVING COUNT(pr.Id_Profissional) > 0;


-- ---------- 3.8 Subconsultas ----------


-- Exames com valor acima da média
SELECT nome_exame, valor
FROM Tipo_Exame
WHERE valor > (SELECT AVG(valor) FROM Tipo_Exame);


-- Pacientes que possuem pelo menos um ASO (IN)
SELECT nome_completo, cargo
FROM Paciente
WHERE Id_Paciente IN (SELECT Id_Paciente FROM ASO);


-- Pacientes sem nenhum agendamento (NOT EXISTS)
SELECT nome_completo
FROM Paciente pa
WHERE NOT EXISTS (
    SELECT 1 FROM Realiza r WHERE r.Id_Paciente = pa.Id_Paciente
);


-- Exame mais caro (subconsulta com MAX)
SELECT nome_exame, valor
FROM Tipo_Exame
WHERE valor = (SELECT MAX(valor) FROM Tipo_Exame);


-- UNION: nomes de todas as pessoas cadastradas (pacientes e profissionais)
SELECT nome_completo AS Nome, 'Paciente' AS Tipo FROM Paciente
UNION
SELECT nome_completo, 'Profissional' FROM Profissional
ORDER BY Nome;





-- ---------- 4.1 COMMIT: atualização confirmada ----------
START TRANSACTION;


UPDATE Paciente
SET telefone = '11966665555'
WHERE cpf = '12345678901';


COMMIT;


SELECT nome_completo, telefone FROM Paciente WHERE cpf = '12345678901';


-- ---------- 4.2 COMMIT: nova empresa cadastrada ----------
START TRANSACTION;


INSERT INTO Empresa
(Razao_Social, Nome_Empresa, cnpj, telefone, email, endereco)
VALUES
('Clinica Ocupacional Ltda', 'Monali', '12345678000210',
'11955554444', 'contato@monali.com', 'Rua F, 200');


COMMIT;


SELECT * FROM Empresa WHERE Nome_Empresa = 'Monali';


-- ---------- 4.3 ROLLBACK: alteração desfeita ----------
START TRANSACTION;


UPDATE Paciente
SET telefone = '11900000000'
WHERE cpf = '12345678902';


-- Dentro da transação o novo número aparece...
SELECT nome_completo, telefone FROM Paciente WHERE cpf = '12345678902';


ROLLBACK;


-- ...e depois do ROLLBACK o número original volta
SELECT nome_completo, telefone FROM Paciente WHERE cpf = '12345678902';


-- ---------- 4.4 ROLLBACK de uma exclusão em massa ----------
START TRANSACTION;


SELECT COUNT(*) AS Pendentes_Antes
FROM Exame_Realizado
WHERE status_exame = 'Pendente';


DELETE FROM Exame_Realizado
WHERE status_exame = 'Pendente';


SELECT COUNT(*) AS Pendentes_Durante
FROM Exame_Realizado
WHERE status_exame = 'Pendente';


ROLLBACK;


SELECT COUNT(*) AS Pendentes_Apos_Rollback
FROM Exame_Realizado
WHERE status_exame = 'Pendente';


START TRANSACTION;


INSERT INTO Agendamento
(data_pagamento, hora_agendamento, tipo_atendimento, status_agendamento, Id_Profissional)
VALUES
('2026-12-18', '10:30:00', 'Periódico', 'Pendente', 1);


SET @novo_agendamento = LAST_INSERT_ID();


INSERT INTO Realiza (Id_Agendamento, Id_Paciente)
VALUES (@novo_agendamento, 2);


INSERT INTO Refere_Se (Id_Tipo_Exame, Id_Agendamento)
VALUES (1, @novo_agendamento), (2, @novo_agendamento);


COMMIT;


SELECT ag.Id_Agendamento, pa.nome_completo AS Paciente, te.nome_exame
FROM Agendamento ag
INNER JOIN Realiza r ON ag.Id_Agendamento = r.Id_Agendamento
INNER JOIN Paciente pa ON r.Id_Paciente = pa.Id_Paciente
INNER JOIN Refere_Se rs ON ag.Id_Agendamento = rs.Id_Agendamento
INNER JOIN Tipo_Exame te ON rs.Id_Tipo_Exame = te.Id_Tipo_Exame
WHERE ag.Id_Agendamento = @novo_agendamento;


-- ---------- 4.6 SAVEPOINT: desfazer apenas parte da transação ----------
START TRANSACTION;


INSERT INTO Paciente
(nome_completo, cpf, data_nascimento, telefone, email, cargo, setor)
VALUES
('Pedro Martins', '12345678911', '1988-03-12', '11988882020',
'pedro@email.com', 'Soldador', 'Produção');


SAVEPOINT sp_paciente;


UPDATE Paciente
SET cargo = 'Supervisor de Produção'
WHERE cpf = '12345678911';


SAVEPOINT sp_cargo;


UPDATE Paciente
SET setor = 'Administrativo'
WHERE cpf = '12345678911';


-- Situação atual: Supervisor de Produção / Administrativo
SELECT nome_completo, cargo, setor FROM Paciente WHERE cpf = '12345678911';


-- Desfaz só a mudança de setor
ROLLBACK TO SAVEPOINT sp_cargo;
SELECT nome_completo, cargo, setor FROM Paciente WHERE cpf = '12345678911';


-- Desfaz também a mudança de cargo (o cadastro continua)
ROLLBACK TO SAVEPOINT sp_paciente;
SELECT nome_completo, cargo, setor FROM Paciente WHERE cpf = '12345678911';


-- Remove o ponto de salvamento e confirma o cadastro
RELEASE SAVEPOINT sp_paciente;


COMMIT;


-- ---------- 4.7 AUTOCOMMIT ----------
-- Por padrão, cada comando é confirmado sozinho (autocommit = 1)
SELECT @@autocommit AS Autocommit_Atual;


SET autocommit = 0;


UPDATE Tipo_Exame
SET valor = valor * 1.20
WHERE categoria_exame = 'Imagem';


SELECT nome_exame, valor FROM Tipo_Exame WHERE categoria_exame = 'Imagem';


ROLLBACK;


SELECT nome_exame, valor FROM Tipo_Exame WHERE categoria_exame = 'Imagem';


SET autocommit = 1;




CREATE INDEX idx_paciente_nome ON Paciente(nome_completo);


CREATE INDEX idx_agendamento_status ON Agendamento(status_agendamento);


CREATE INDEX idx_exame_status ON Exame_Realizado(status_exame);


SHOW INDEX FROM Paciente;


EXPLAIN SELECT * FROM Paciente WHERE nome_completo = 'Carlos Silva';