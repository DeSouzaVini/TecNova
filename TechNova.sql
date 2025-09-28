
-- BANCO DE DADOS: TechNova Gestão

-- Banco de Dados TechNova

CREATE DATABASE TECHNOVA;

-- Tabela Departamentos
CREATE TABLE Departamentos (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    gerente_id BIGINT UNSIGNED UNIQUE
) ENGINE=InnoDB;

-- Tabela Funcionarios
CREATE TABLE Funcionarios (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    departamento_id BIGINT UNSIGNED,
    cargo VARCHAR(50),
    data_admissao DATETIME DEFAULT CURRENT_TIMESTAMP,
    salario DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_funcionarios_departamento FOREIGN KEY (departamento_id)
        REFERENCES Departamentos(id) ON DELETE SET NULL
) ENGINE=InnoDB;


-- Tabela Clientes
CREATE TABLE Clientes (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    contato VARCHAR(100),
    telefone VARCHAR(20),
    email VARCHAR(100),
    endereco TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Tabela Projetos
CREATE TABLE Projetos (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cliente_id BIGINT UNSIGNED NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    status VARCHAR(50) NOT NULL CHECK (status IN ('Em andamento', 'Concluído', 'Cancelado')),
    gerente_projeto_id BIGINT UNSIGNED,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projetos_cliente FOREIGN KEY (cliente_id) REFERENCES Clientes(id) ON DELETE CASCADE,
    CONSTRAINT fk_projetos_gerente FOREIGN KEY (gerente_projeto_id) REFERENCES Funcionarios(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Tabela FuncionariosProjetos (N:N)
CREATE TABLE FuncionariosProjetos (
    funcionario_id BIGINT UNSIGNED,
    projeto_id BIGINT UNSIGNED,
    PRIMARY KEY (funcionario_id, projeto_id),
    CONSTRAINT fk_fp_funcionario FOREIGN KEY (funcionario_id) REFERENCES Funcionarios(id) ON DELETE CASCADE,
    CONSTRAINT fk_fp_projeto FOREIGN KEY (projeto_id) REFERENCES Projetos(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Tabela Tarefas
CREATE TABLE Tarefas (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    projeto_id BIGINT UNSIGNED NOT NULL,
    descricao TEXT NOT NULL,
    responsavel_id BIGINT UNSIGNED,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    status VARCHAR(50) NOT NULL CHECK (status IN ('Pendente', 'Em progresso', 'Concluída')),
    prioridade VARCHAR(20) NOT NULL CHECK (prioridade IN ('Baixa', 'Média', 'Alta')),
    CONSTRAINT fk_tarefas_projeto FOREIGN KEY (projeto_id) REFERENCES Projetos(id) ON DELETE CASCADE,
    CONSTRAINT fk_tarefas_responsavel FOREIGN KEY (responsavel_id) REFERENCES Funcionarios(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Tabela Faturas
CREATE TABLE Faturas (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    cliente_id BIGINT UNSIGNED NOT NULL,
    projeto_id BIGINT UNSIGNED NOT NULL,
    data_emissao DATE NOT NULL,
    data_vencimento DATE NOT NULL,
    valor DECIMAL(12,2) NOT NULL CHECK (valor >= 0),
    status VARCHAR(50) NOT NULL CHECK (status IN ('Paga', 'Pendente', 'Atrasada')),
    CONSTRAINT fk_faturas_cliente FOREIGN KEY (cliente_id) REFERENCES Clientes(id) ON DELETE CASCADE,
    CONSTRAINT fk_faturas_projeto FOREIGN KEY (projeto_id) REFERENCES Projetos(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Índices
CREATE INDEX idx_funcionarios_departamento_id ON Funcionarios(departamento_id);
CREATE INDEX idx_projetos_cliente_id ON Projetos(cliente_id);
CREATE INDEX idx_tarefas_projeto_id ON Tarefas(projeto_id);
CREATE INDEX idx_faturas_cliente_id ON Faturas(cliente_id);

-- Inserções

-- Departamentos
INSERT INTO Departamentos (nome) VALUES
('Desenvolvimento'),
('Suporte Técnico'),
('Comercial'),
('Recursos Humanos');

-- Funcionários
INSERT INTO Funcionarios (nome, email, telefone, departamento_id, cargo, data_admissao, salario) VALUES
('Carlos Silva', 'carlos.silva@technova.com', '11999990000', 1, 'Gerente de Desenvolvimento', '2020-01-15', 12000.00),
('Mariana Costa', 'mariana.costa@technova.com', '11988881111', 1, 'Desenvolvedora Sênior', '2021-03-10', 9000.00),
('João Pereira', 'joao.pereira@technova.com', '11977772222', 2, 'Analista de Suporte', '2019-11-05', 4500.00),
('Ana Souza', 'ana.souza@technova.com', '11966663333', 3, 'Executiva de Vendas', '2022-06-20', 6000.00),
('Lucas Almeida', 'lucas.almeida@technova.com', '11955554444', 4, 'Analista de RH', '2021-09-01', 5000.00),
('Fernanda Lima', 'fernanda.lima@technova.com', '11944445555', 1, 'Desenvolvedora Júnior', '2023-01-10', 4000.00),
('Rafael Gomes', 'rafael.gomes@technova.com', '11933332222', 1, 'Estagiário de TI', '2024-02-15', 2000.00);

-- Atualizar gerente de departamento
UPDATE Departamentos SET gerente_id = 1 WHERE nome = 'Desenvolvimento';

-- Clientes
INSERT INTO Clientes (nome, contato, telefone, email, endereco) VALUES
('Empresa Alpha', 'Roberto Martins', '1133334444', 'roberto@alpha.com', 'Av. Paulista, 1000, São Paulo'),
('Beta Corp', 'Sofia Almeida', '1144445555', 'sofia@beta.com', 'Rua das Flores, 200, Campinas'),
('Gamma Ltda', 'Pedro Santos', '1155556666', 'pedro@gamma.com', 'Av. Brasil, 300, Rio de Janeiro');

-- Projetos
INSERT INTO Projetos (nome, cliente_id, data_inicio, data_fim, status, gerente_projeto_id) VALUES
('Sistema de Gestão Alpha', 1, '2023-01-01', NULL, 'Em andamento', 1),
('Portal Beta', 2, '2022-05-15', '2023-02-28', 'Concluído', 1),
('App Gamma', 3, '2023-03-01', NULL, 'Em andamento', 1);

-- Funcionários em projetos
INSERT INTO FuncionariosProjetos VALUES
(2,1), (6,1), (7,1),
(2,2), (3,2),
(2,3), (6,3);

-- Tarefas
INSERT INTO Tarefas (projeto_id, descricao, responsavel_id, data_inicio, data_fim, status, prioridade) VALUES
(1, 'Desenvolver módulo de login', 2, '2023-01-05', '2023-01-20', 'Concluída', 'Alta'),
(1, 'Implementar dashboard', 6, '2023-01-21', NULL, 'Em progresso', 'Alta'),
(3, 'Criar API para integração', 2, '2023-03-05', NULL, 'Pendente', 'Média'),
(2, 'Testes finais e deploy', 2, '2023-02-01', '2023-02-28', 'Concluída', 'Alta');

-- Faturas
INSERT INTO Faturas (cliente_id, projeto_id, data_emissao, data_vencimento, valor, status) VALUES
(1, 1, '2023-02-01', '2023-02-15', 50000.00, 'Paga'),
(2, 2, '2022-06-01', '2022-06-15', 30000.00, 'Paga'),
(3, 3, '2023-04-01', '2023-04-15', 45000.00, 'Pendente');

-- Consultas úteis

-- Projetos ativos com gerente e cliente
SELECT p.nome AS projeto, c.nome AS cliente, f.nome AS gerente
FROM Projetos p
JOIN Clientes c ON p.cliente_id = c.id
LEFT JOIN Funcionarios f ON p.gerente_projeto_id = f.id
WHERE p.status = 'Em andamento';

-- Receita total por cliente
SELECT c.nome AS cliente, SUM(fa.valor) AS receita_total
FROM Faturas fa
JOIN Clientes c ON fa.cliente_id = c.id
WHERE fa.status = 'Paga'
GROUP BY c.nome
ORDER BY receita_total DESC;

-- Funcionários em múltiplos projetos
SELECT f.nome, COUNT(DISTINCT fp.projeto_id) AS qtd_projetos
FROM Funcionarios f
JOIN FuncionariosProjetos fp ON f.id = fp.funcionario_id
GROUP BY f.nome
HAVING COUNT(DISTINCT fp.projeto_id) > 1;

-- Projetos atrasados
SELECT p.nome, p.data_fim, c.nome AS cliente
FROM Projetos p
JOIN Clientes c ON p.cliente_id = c.id
WHERE p.data_fim IS NOT NULL AND p.data_fim < CURRENT_DATE AND p.status != 'Concluído';
