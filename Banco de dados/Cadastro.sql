
CREATE DATABASE sistema_login;

USE sistema_login;

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único
    nome VARCHAR(100) NOT NULL,        -- Nome do usuário
    email VARCHAR(100) NOT NULL UNIQUE, -- Email único
    senha VARCHAR(255) NOT NULL,       -- Senha (armazenada como hash)
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Data de cadastro
);

CREATE TABLE auditoria (
    id INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único
    usuario_id INT NOT NULL,           -- Relaciona com a tabela de usuários
    acao VARCHAR(255) NOT NULL,        -- Descrição da ação (ex.: "Login", "Cadastro")
    data_acao TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- Data e hora da ação
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) -- Chave estrangeira
);

CREATE TABLE tentativas_login (
    id INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único
    email VARCHAR(100) NOT NULL,       -- Email usado na tentativa
    sucesso BOOLEAN NOT NULL,          -- Indica se a tentativa foi bem-sucedida
    ip_address VARCHAR(45),            -- Endereço IP do usuário
    data_tentativa TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Data e hora da tentativa
);

INSERT INTO usuarios (nome, email, senha)
VALUES 
('João Silva', 'joao@email.com', 'senha123'),
('Maria Oliveira', 'maria@email.com', 'senha456');

INSERT INTO auditoria (usuario_id, acao)
VALUES 
(1, 'Login realizado'),
(2, 'Cadastro realizado');

INSERT INTO tentativas_login (email, sucesso, ip_address)
VALUES 
('joao@email.com', TRUE, '192.168.0.1'),
('maria@email.com', FALSE, '192.168.0.2');

SELECT * FROM usuarios;

SELECT * FROM auditoria;

SELECT * FROM tentativas_login;