CREATE DATABASE IF NOT EXISTS sistema_clinica;
USE sistema_clinica;

-- 1. Tabela: Clinica_Medica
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

-- 2. Tabela: Medico
CREATE TABLE Medico (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    crm VARCHAR(20) NOT NULL UNIQUE,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    nome_completo VARCHAR(100) NOT NULL,
    nome_especialidade VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    genero VARCHAR(20),
    data_nascimento DATE,
    idade INT
);

-- 3. Tabela: Paciente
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

-- 4. Tabela: Escala_Trabalho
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

-- 5. Tabela: Consulta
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

-- 6. Tabela: Pagamento
CREATE TABLE Pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    metodo_pagamento VARCHAR(20) NOT NULL,
    status_pagamento VARCHAR(20) NOT NULL,
    gerar_recibo BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_pagamento_consulta FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta) ON DELETE CASCADE
);

-- 7. Tabela: Prontuario_Eletronico
CREATE TABLE Prontuario_Eletronico (
    id_prontuario INT AUTO_INCREMENT PRIMARY KEY,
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
    CONSTRAINT fk_prontuario_medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico),
    CONSTRAINT fk_prontuario_paciente FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente)
);

-- 8. Tabela Associativa: Clinica_Medico (Relacionamento Contrata)
CREATE TABLE Clinica_Medico (
    id_clinica_medica INT NOT NULL,
    id_medico INT NOT NULL,
    PRIMARY KEY (id_clinica_medica, id_medico),
    CONSTRAINT fk_cm_clinica FOREIGN KEY (id_clinica_medica) REFERENCES Clinica_Medica(id_clinica_medica) ON DELETE CASCADE,
    CONSTRAINT fk_cm_medico FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE CASCADE
);

-- 9. Tabela Associativa: Clinica_Paciente (Relacionamento Cadastra)
CREATE TABLE Clinica_Paciente (
    id_clinica_medica INT NOT NULL,
    id_paciente INT NOT NULL,
    PRIMARY KEY (id_clinica_medica, id_paciente),
    CONSTRAINT fk_cp_clinica FOREIGN KEY (id_clinica_medica) REFERENCES Clinica_Medica(id_clinica_medica) ON DELETE CASCADE,
    CONSTRAINT fk_cp_paciente FOREIGN KEY (id_paciente) REFERENCES Paciente(id_paciente) ON DELETE CASCADE
);