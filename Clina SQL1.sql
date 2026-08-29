-- ============================================================================
-- MÓDULO 2: IMPLEMENTAÇÃO DO BANCO DE DADOS CLINICA_CARE (DDL, DML, DQL)
-- ============================================================================

DROP DATABASE IF EXISTS clinica_care;
CREATE DATABASE clinica_care;
USE clinica_care;

-- ============================================================================
-- 1. CRIAÇÃO DO BANCO DE DADOS E TABELAS (DDL)
-- ============================================================================

-- Criacao da tabela: Clinica_Medica
CREATE TABLE Clinica_Medica (
    id_clinica_medica INT AUTO_INCREMENT PRIMARY KEY,
    cnpj VARCHAR(14) NOT NULL UNIQUE,
    cnes VARCHAR(20) NOT NULL UNIQUE,
    razao_social VARCHAR(150) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    horario_funcionamento VARCHAR(100),
    site_web VARCHAR(100),
    quantidade_paciente INT DEFAULT 0
);

-- Criacao da tabela: Especialidade
CREATE TABLE Especialidade (
    id_especialidade INT AUTO_INCREMENT PRIMARY KEY,
    nome_especialidade VARCHAR(100) NOT NULL UNIQUE
);

-- Criacao da tabela: Medico
CREATE TABLE Medico (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    crm VARCHAR(20) NOT NULL UNIQUE,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    nome_completo VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    genero VARCHAR(20),
    data_nascimento DATE,
    idade INT
);

-- Criacao da tabela: Paciente
CREATE TABLE Paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    nome_completo VARCHAR(100) NOT NULL,
    endereco VARCHAR(255),
    telefone VARCHAR(20),
    email VARCHAR(100),
    data_nascimento DATE,
    genero VARCHAR(20),
    idade INT
);

-- Criacao da tabela: Escala_Trabalho
CREATE TABLE Escala_Trabalho (
    id_escala INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    dia_semana VARCHAR(20) NOT NULL,
    horario_inicio TIME NOT NULL,
    horario_fim TIME NOT NULL,
    intervalo_inicio TIME,
    intervalo_fim TIME,
    num_consultorio VARCHAR(10),
    vaga_maxima INT,
    status_disponibilidade VARCHAR(20) NOT NULL,
    CONSTRAINT fk_escala_medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE CASCADE
);

-- Criacao da tabela: Consulta
CREATE TABLE Consulta (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    id_clinica_medica INT NOT NULL,
    data DATE NOT NULL,
    hora TIME NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    status_agendamento VARCHAR(20) NOT NULL,
    tipo_consulta VARCHAR(50),
    turno VARCHAR(20),
    remarcar BOOLEAN DEFAULT FALSE,
    link_telemedicina VARCHAR(255),
    CONSTRAINT fk_consulta_paciente FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente),
    CONSTRAINT fk_consulta_medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico),
    CONSTRAINT fk_consulta_clinica FOREIGN KEY (id_clinica_medica) REFERENCES Clinica_Medica(id_clinica_medica)
);

-- Criacao da tabela: Pagamento
CREATE TABLE Pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT NOT NULL,
    id_paciente INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    metodo_pagamento VARCHAR(30) NOT NULL,
    status_pagamento VARCHAR(20) NOT NULL,
    gerar_recibo BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_pagamento_consulta FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta) ON DELETE CASCADE,
    CONSTRAINT fk_pagamento_paciente FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente)
);

-- Criacao da tabela: Prontuario_Eletronico
CREATE TABLE Prontuario_Eletronico (
    id_prontuario INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT NOT NULL,
    id_medico INT NOT NULL,
    id_paciente INT NOT NULL,
    identificacao VARCHAR(50),
    diagnostico TEXT,
    sintoma TEXT,
    medicamento TEXT,
    historico_saude TEXT,
    prescricao TEXT,
    exame TEXT,
    evolucao_clinica TEXT,
    tipo_sanguineo VARCHAR(5),
    CONSTRAINT fk_prontuario_consulta FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta) ON DELETE CASCADE,
    CONSTRAINT fk_prontuario_medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico),
    CONSTRAINT fk_prontuario_paciente FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente)
);

-- Criacao das tabelas N:N (Relacionamentos)
CREATE TABLE Clinica_Medico (
    id_clinica_medica INT NOT NULL,
    id_medico INT NOT NULL,
    PRIMARY KEY (id_clinica_medica, id_medico),
    CONSTRAINT fk_cm_clinica FOREIGN KEY (id_clinica_medica) REFERENCES Clinica_Medica(id_clinica_medica) ON DELETE CASCADE,
    CONSTRAINT fk_cm_medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE CASCADE
);

CREATE TABLE Clinica_Paciente (
    id_clinica_medica INT NOT NULL,
    id_paciente INT NOT NULL,
    PRIMARY KEY (id_clinica_medica, id_paciente),
    CONSTRAINT fk_cp_clinica FOREIGN KEY (id_clinica_medica) REFERENCES Clinica_Medica(id_clinica_medica) ON DELETE CASCADE,
    CONSTRAINT fk_cp_paciente FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente) ON DELETE CASCADE
);

CREATE TABLE Medico_Especialidade (
    id_medico INT NOT NULL,
    id_especialidade INT NOT NULL,
    PRIMARY KEY (id_medico, id_especialidade),
    CONSTRAINT fk_me_medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE CASCADE,
    CONSTRAINT fk_me_especialidade FOREIGN KEY (id_especialidade) REFERENCES Especialidade(id_especialidade) ON DELETE CASCADE
);

-- ============================================================================
-- 2. INSERÇÃO DE DADOS REALISTAS (DML) - 12 REGISTROS POR TABELA
-- ============================================================================

-- Insercao na tabela: Clinica_Medica
INSERT INTO Clinica_Medica (cnpj, cnes, razao_social, endereco, telefone, email, horario_funcionamento, site_web, quantidade_paciente) VALUES
('11111111000101', 'CNES001', 'Clinica Care Central', 'Av. Brasil, 1000', '8330000001', 'contato@carecentral.com', '07:00 as 19:00', 'www.carecentral.com', 500),
('22222222000102', 'CNES002', 'Clinica Care Norte', 'Rua das Flores, 200', '8330000002', 'norte@carecentral.com', '08:00 as 18:00', 'www.carenorte.com', 300),
('33333333000103', 'CNES003', 'Clinica Care Sul', 'Av. Epitacio Pessoa, 500', '8330000003', 'sul@carecentral.com', '07:00 as 20:00', 'www.caresul.com', 450),
('44444444000104', 'CNES004', 'Clinica Care Leste', 'Rua dos Bananeiros, 40', '8330000004', 'leste@carecentral.com', '08:00 as 17:00', 'www.careleste.com', 200),
('55555555000105', 'CNES005', 'Clinica Care Oeste', 'Av. Pedro II, 300', '8330000005', 'oeste@carecentral.com', '07:00 as 18:00', 'www.careoeste.com', 150),
('66666666000106', 'CNES006', 'Clinica Care Praia', 'Av. Cabo Branco, 150', '8330000006', 'praia@carecentral.com', '08:00 as 22:00', 'www.carepraia.com', 600),
('77777777000107', 'CNES007', 'Clinica Care Centro', 'Rua Maciel Pinheiro, 80', '8330000007', 'centro@carecentral.com', '07:00 as 19:00', 'www.carecentro.com', 400),
('88888888000108', 'CNES008', 'Clinica Care Infantil', 'Rua das Criancas, 12', '8330000008', 'pediatria@carecentral.com', '08:00 as 18:00', 'www.careinfantil.com', 350),
('99999999000109', 'CNES009', 'Clinica Care Mulher', 'Av. Manais, 99', '8330000009', 'mulher@carecentral.com', '08:00 as 18:00', 'www.caremulher.com', 280),
('10101010000110', 'CNES010', 'Clinica Care Coracao', 'Rua dos Cardiologistas, 5', '8330000010', 'coracao@carecentral.com', '07:00 as 17:00', 'www.carecoracao.com', 190),
('12121212000111', 'CNES011', 'Clinica Care Trauma', 'Av. Principal, 1010', '8330000011', 'trauma@carecentral.com', '24 Horas', 'www.caretrauma.com', 800),
('13131313000112', 'CNES012', 'Clinica Care Olhos', 'Rua da Visao, 77', '8330000012', 'olhos@carecentral.com', '08:00 as 17:00', 'www.careolhos.com', 220);

-- Insercao na tabela: Especialidade
INSERT INTO Especialidade (nome_especialidade) VALUES
('Cardiologia'), ('Pediatria'), ('Dermatologia'), ('Psiquiatria'), 
('Pneumologia'), ('Oftalmologia'), ('Ortopedia'), ('Ginecologia'),
('Neurologia'), ('Endocrinologia'), ('Gastroenterologia'), ('Urologia');

-- Insercao na tabela: Medico
INSERT INTO Medico (crm, cpf, nome_completo, telefone, email, genero, data_nascimento, idade) VALUES
('CRM-PB 1001', '11111111101', 'Dr. Carlos Eduardo', '83991110001', 'carlos@medico.com', 'Masculino', '1980-05-12', 46),
('CRM-PB 1002', '11111111102', 'Dra. Ana Maria', '83991110002', 'ana@medico.com', 'Feminino', '1985-08-20', 41),
('CRM-PB 1003', '11111111103', 'Dr. Roberto Alves', '83991110003', 'roberto@medico.com', 'Masculino', '1975-02-15', 51),
('CRM-PB 1004', '11111111104', 'Dra. Juliana Paes', '83991110004', 'juliana@medico.com', 'Feminino', '1990-11-30', 35),
('CRM-PB 1005', '11111111105', 'Dr. Marcos Vinicius', '83991110005', 'marcos@medico.com', 'Masculino', '1982-01-10', 44),
('CRM-PB 1006', '11111111106', 'Dra. Beatriz Costa', '83991110006', 'beatriz@medico.com', 'Feminino', '1988-04-25', 38),
('CRM-PB 1007', '11111111107', 'Dr. Fernando Dias', '83991110007', 'fernando@medico.com', 'Masculino', '1979-09-09', 47),
('CRM-PB 1008', '11111111108', 'Dra. Camila Pitanga', '83991110008', 'camila@medico.com', 'Feminino', '1992-03-14', 34),
('CRM-PB 1009', '11111111109', 'Dr. Lucas Lima', '83991110009', 'lucas@medico.com', 'Masculino', '1984-07-07', 42),
('CRM-PB 1010', '11111111110', 'Dra. Patricia Pillar', '83991110010', 'patricia@medico.com', 'Feminino', '1976-12-01', 50),
('CRM-PB 1011', '11111111111', 'Dr. Gabriel Medina', '83991110011', 'gabriel@medico.com', 'Masculino', '1991-06-18', 35),
('CRM-PB 1012', '11111111112', 'Dra. Sofia Alcantara', '83991110012', 'sofia@medico.com', 'Feminino', '1987-10-10', 39);

-- Insercao na tabela: Paciente
INSERT INTO Paciente (cpf, nome_completo, endereco, telefone, email, data_nascimento, genero, idade) VALUES
('22222222201', 'Joao da Silva', 'Rua A, 10', '83988880001', 'joao@paciente.com', '1990-01-01', 'Masculino', 36),
('22222222202', 'Maria Oliveira', 'Rua B, 20', '83988880002', 'maria@paciente.com', '1995-02-02', 'Feminino', 31),
('22222222203', 'Pedro Santos', 'Rua C, 30', '83988880003', 'pedro@paciente.com', '1985-03-03', 'Masculino', 41),
('22222222204', 'Ana Lucia Souza', 'Rua D, 40', '83988880004', 'analucia@paciente.com', '2000-04-04', 'Feminino', 26),
('22222222205', 'Lucas Ferreira', 'Rua E, 50', '83988880005', 'lucasf@paciente.com', '1978-05-05', 'Masculino', 48),
('22222222206', 'Carla Rocha', 'Rua F, 60', '83988880006', 'carla@paciente.com', '1992-06-06', 'Feminino', 34),
('22222222207', 'Rafael Lima', 'Rua G, 70', '83988880007', 'rafael@paciente.com', '1988-07-07', 'Masculino', 38),
('22222222208', 'Fernanda Torres', 'Rua H, 80', '83988880008', 'fernandat@paciente.com', '1965-08-08', 'Feminino', 61),
('22222222209', 'Bruno Gagliasso', 'Rua I, 90', '83988880009', 'bruno@paciente.com', '1982-09-09', 'Masculino', 44),
('22222222210', 'Juliana Paiva', 'Rua J, 100', '83988880010', 'jpaiva@paciente.com', '1998-10-10', 'Feminino', 27),
('22222222211', 'Thiago Lacerda', 'Rua K, 110', '83988880011', 'thiago@paciente.com', '1975-11-11', 'Masculino', 50),
('22222222212', 'Vanessa Giacomo', 'Rua L, 120', '83988880012', 'vanessa@paciente.com', '1989-12-12', 'Feminino', 36);

-- Insercao na tabela: Escala_Trabalho
INSERT INTO Escala_Trabalho (id_medico, dia_semana, horario_inicio, horario_fim, intervalo_inicio, intervalo_fim, num_consultorio, vaga_maxima, status_disponibilidade) VALUES
(1, 'Segunda-Feira', '08:00:00', '12:00:00', '10:00:00', '10:30:00', '101', 10, 'Ativa'),
(2, 'Terca-Feira', '13:00:00', '17:00:00', '15:00:00', '15:30:00', '102', 8, 'Ativa'),
(3, 'Quarta-Feira', '08:00:00', '12:00:00', '10:00:00', '10:30:00', '103', 12, 'Ativa'),
(4, 'Quinta-Feira', '14:00:00', '18:00:00', '16:00:00', '16:30:00', '104', 10, 'Ativa'),
(5, 'Sexta-Feira', '07:00:00', '13:00:00', '10:00:00', '10:30:00', '105', 15, 'Ativa'),
(6, 'Segunda-Feira', '13:00:00', '17:00:00', '15:00:00', '15:30:00', '106', 8, 'Ativa'),
(7, 'Terca-Feira', '08:00:00', '12:00:00', '10:00:00', '10:30:00', '107', 10, 'Ativa'),
(8, 'Quarta-Feira', '13:00:00', '17:00:00', '15:00:00', '15:30:00', '108', 6, 'Ativa'),
(9, 'Quinta-Feira', '08:00:00', '12:00:00', '10:00:00', '10:30:00', '109', 10, 'Ativa'),
(10, 'Sexta-Feira', '13:00:00', '17:00:00', '15:00:00', '15:30:00', '110', 12, 'Ativa'),
(11, 'Sabado', '08:00:00', '12:00:00', '10:00:00', '10:30:00', '111', 5, 'Ativa'),
(12, 'Segunda-Feira', '14:00:00', '18:00:00', '16:00:00', '16:30:00', '112', 10, 'Ativa');

-- Insercao na tabela: Consulta
INSERT INTO Consulta (id_paciente, id_medico, id_clinica_medica, data, hora, valor, status_agendamento, tipo_consulta, turno, remarcar, link_telemedicina) VALUES
(1, 1, 1, '2026-08-01', '08:30:00', 250.00, 'Realizada', 'Presencial', 'Manha', FALSE, NULL),
(2, 2, 2, '2026-08-02', '14:00:00', 200.00, 'Realizada', 'Presencial', 'Tarde', FALSE, NULL),
(3, 3, 3, '2026-08-03', '09:00:00', 300.00, 'Realizada', 'Telemedicina', 'Manha', FALSE, 'https://telemed.care.com/c3'),
(4, 4, 4, '2026-08-04', '15:00:00', 180.00, 'Cancelada', 'Presencial', 'Tarde', TRUE, NULL),
(5, 5, 5, '2026-08-05', '10:00:00', 220.00, 'Realizada', 'Presencial', 'Manha', FALSE, NULL),
(6, 6, 6, '2026-08-06', '16:00:00', 280.00, 'Agendada', 'Presencial', 'Tarde', FALSE, NULL),
(7, 7, 7, '2026-08-07', '11:00:00', 250.00, 'Realizada', 'Presencial', 'Manha', FALSE, NULL),
(8, 8, 8, '2026-08-08', '14:30:00', 190.00, 'Realizada', 'Telemedicina', 'Tarde', FALSE, 'https://telemed.care.com/c8'),
(9, 9, 9, '2026-08-09', '08:00:00', 350.00, 'Realizada', 'Presencial', 'Manha', FALSE, NULL),
(10, 10, 10, '2026-08-10', '13:30:00', 400.00, 'Agendada', 'Presencial', 'Tarde', FALSE, NULL),
(11, 11, 11, '2026-08-11', '09:30:00', 210.00, 'Realizada', 'Presencial', 'Manha', FALSE, NULL),
(12, 12, 12, '2026-08-12', '15:30:00', 260.00, 'Realizada', 'Presencial', 'Tarde', FALSE, NULL);

-- Insercao na tabela: Pagamento
INSERT INTO Pagamento (id_consulta, id_paciente, valor, metodo_pagamento, status_pagamento, gerar_recibo) VALUES
(1, 1, 250.00, 'Dinheiro', 'Pago', TRUE),
(2, 2, 200.00, 'Pix', 'Pago', TRUE),
(3, 3, 300.00, 'Cartao de Credito', 'Pago', TRUE),
(4, 4, 180.00, 'Convenio', 'Cancelado', FALSE),
(5, 5, 220.00, 'Cartao de Debito', 'Pago', TRUE),
(6, 6, 280.00, 'Pix', 'Pendente', TRUE),
(7, 7, 250.00, 'Dinheiro', 'Pago', TRUE),
(8, 8, 190.00, 'Convenio', 'Pago', TRUE),
(9, 9, 350.00, 'Cartao de Credito', 'Pago', TRUE),
(10, 10, 400.00, 'Pix', 'Pendente', FALSE),
(11, 11, 210.00, 'Cartao de Debito', 'Pago', TRUE),
(12, 12, 260.00, 'Dinheiro', 'Pago', TRUE);

-- Insercao na tabela: Prontuario_Eletronico
INSERT INTO Prontuario_Eletronico (id_consulta, id_medico, id_paciente, identificacao, diagnostico, sintoma, medicamento, historico_saude, prescricao, exame, evolucao_clinica, tipo_sanguineo) VALUES
(1, 1, 1, 'PRONT-001', 'Hipertensao Arterial', 'Dor de cabeca, tontura', 'Losartana 50mg', 'Sem comorbidades graves', 'Tomar 1 comprimido ao dia', 'Ecocardiograma', 'Paciente estavel', 'O+'),
(2, 2, 2, 'PRONT-002', 'Amigdalite Aguda', 'Dor de garganta, febre', 'Amoxicilina 500mg', 'Alergia a Dipirona', 'Tomar de 8 em 8 horas por 7 dias', 'Hemograma Completo', 'Febre cessada', 'A+'),
(3, 3, 3, 'PRONT-003', 'Dermatite de Contato', 'Coceira na pele, vermelhidao', 'Dexametasona Creme', 'Hipertenso', 'Aplicar 2x ao dia', 'Nenhum', 'Lesoes reduzidas', 'B-'),
(4, 4, 4, 'PRONT-004', 'Ansiedade Generalizada', 'Insonia, taquicardia', 'Sertralina 50mg', 'Sem historico previo', 'Tomar pela manha', 'Nenhum', 'Em acompanhamento', 'AB+'),
(5, 5, 5, 'PRONT-005', 'Asma Bronquica', 'Falta de ar, chiado no peito', 'Salbutamol Spray', 'Asmatico desde a infancia', 'Usar em crises de falta de ar', 'Espirometria', 'Melhora da capacidade respiratoria', 'O-'),
(6, 6, 6, 'PRONT-006', 'Miopia', 'Dificuldade para enxergar longe', 'Oculos de grau', 'Sem historico', 'Uso continuo de lentes corrigidas', 'Exame de Refracao', 'Grau estabilizado', 'A-'),
(7, 7, 7, 'PRONT-007', 'Entorse no Tornozelo', 'Dor e inchaco no pe direito', 'Ibuprofeno 600mg', 'Nenhum', 'Repouso e compressa de gelo', 'Raio-X de Tornozelo', 'Sem fraturas', 'O+'),
(8, 8, 8, 'PRONT-008', 'Rotina Ginecologica', 'Check-up anual', 'Multivitaminico', 'Sem alteracoes', 'Manter rotina saudavel', 'Papanicolau', 'Exames normais', 'B+'),
(9, 9, 9, 'PRONT-009', 'Enxaqueca Cronica', 'Dor pulsatil forte', 'Sumatriptana 50mg', 'Enxaqueca familiar', 'Tomar no inicio da crise', 'Ressonancia Magnetica', 'Aguardando exames', 'AB-'),
(10, 10, 10, 'PRONT-010', 'Diabetes Tipo 2', 'Sede excessiva, fadiga', 'Metformina 850mg', 'Obesidade grau 1', 'Tomar junto as refeicoes', 'Glicemia em Jejum', 'Niveis glicemicos altos', 'O+'),
(11, 11, 11, 'PRONT-011', 'Gastrite Aguda', 'Dor no estomago, azia', 'Omeprazol 20mg', 'Fumante', 'Tomar em jejum por 28 dias', 'Endoscopia Digestiva', 'Melhora da queimacao', 'A+'),
(12, 12, 12, 'PRONT-012', 'Calculo Renal', 'Dor lombar intensa', 'Cetonofeno 100mg', 'Historico de calculos', 'Ingerir bastante agua', 'Ultrassom Renal', 'Pedra expulsa', 'O+');

-- Insercoes nas Tabelas Associativas N:N
INSERT INTO Clinica_Medico (id_clinica_medica, id_medico) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (11, 11), (12, 12);

INSERT INTO Clinica_Paciente (id_clinica_medica, id_paciente) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (11, 11), (12, 12);

INSERT INTO Medico_Especialidade (id_medico, id_especialidade) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (11, 11), (12, 12);

-- ============================================================================
-- 2.1 OPERAÇÕES DE UPDATE (MÍNIMO 3 EXIGIDAS)
-- ============================================================================

-- Update 1: Atualizar o status de agendamento de uma consulta
UPDATE Consulta 
SET status_agendamento = 'Realizada' 
WHERE id_consulta = 6;

-- Update 2: Atualizar valor de uma consulta específica
UPDATE Consulta 
SET valor = 230.00 
WHERE id_consulta = 5;

-- Update 3: Atualizar endereco e telefone de um paciente cadastrado
UPDATE Paciente 
SET endereco = 'Rua Nova, 500', telefone = '83999999999' 
WHERE id_paciente = 1;

-- ============================================================================
-- 3. CONSULTAS E ANÁLISES (DQL)
-- ============================================================================

-- 3.1 Consultas de Agregação / Agrupamento (COUNT, SUM, AVG, MAX, MIN)

-- Agregação 1: Média do valor das consultas agendadas por Especialidade Médica (AVG)
SELECT e.nome_especialidade, AVG(c.valor) AS media_valor_consulta
FROM Consulta c
JOIN Medico m ON c.id_medico = m.id_medico
JOIN Medico_Especialidade me ON m.id_medico = me.id_medico
JOIN Especialidade e ON me.id_especialidade = e.id_especialidade
GROUP BY e.nome_especialidade;

-- Agregação 2: Total de faturamento (SUM) acumulado por Médico em pagamentos confirmados
SELECT m.nome_completo AS medico, SUM(p.valor) AS total_faturado
FROM Pagamento p
JOIN Consulta c ON p.id_consulta = c.id_consulta
JOIN Medico m ON c.id_medico = m.id_medico
WHERE p.status_pagamento = 'Pago'
GROUP BY m.nome_completo;

-- Agregação 3: Quantidade total de pacientes associados a cada Clínica Médica (COUNT)
SELECT cm.razao_social, COUNT(cp.id_paciente) AS qtd_pacientes
FROM Clinica_Medica cm
LEFT JOIN Clinica_Paciente cp ON cm.id_clinica_medica = cp.id_clinica_medica
GROUP BY cm.razao_social;

-- Agregação 4: Maior e menor valor de consulta praticado na rede (MAX e MIN)
SELECT MAX(valor) AS maior_valor_consulta, MIN(valor) AS menor_valor_consulta 
FROM Consulta;


-- 3.2 Consultas com Operações de JOIN (INNER, LEFT, RIGHT)

-- JOIN 1: INNER JOIN - Pacientes com histórico de consultas e o nome do médico correspondente
SELECT p.nome_completo AS paciente, c.data, c.hora, m.nome_completo AS medico, c.status_agendamento
FROM Consulta c
INNER JOIN Paciente p ON c.id_paciente = p.id_paciente
INNER JOIN Medico m ON c.id_medico = m.id_medico;

-- JOIN 2: INNER JOIN - Consultas com dados consolidados da clínica, médico e paciente
SELECT c.id_consulta, cm.razao_social AS clinica, m.nome_completo AS medico, p.nome_completo AS paciente, c.valor
FROM Consulta c
INNER JOIN Clinica_Medica cm ON c.id_clinica_medica = cm.id_clinica_medica
INNER JOIN Medico m ON c.id_medico = m.id_medico
INNER JOIN Paciente p ON c.id_paciente = p.id_paciente;

-- JOIN 3: LEFT JOIN - Médicos e suas respectivas escalas de trabalho
SELECT m.nome_completo AS medico, m.crm, et.dia_semana, et.horario_inicio, et.horario_fim, et.num_consultorio
FROM Medico m
LEFT JOIN Escala_Trabalho et ON m.id_medico = et.id_medico;

-- JOIN 4: RIGHT JOIN - Prescrições do Prontuário Eletrônico associadas às informações do paciente
SELECT p.nome_completo AS paciente, pr.diagnostico, pr.prescricao, pr.medicamento, pr.tipo_sanguineo
FROM Prontuario_Eletronico pr
RIGHT JOIN Paciente p ON pr.id_paciente = p.id_paciente;