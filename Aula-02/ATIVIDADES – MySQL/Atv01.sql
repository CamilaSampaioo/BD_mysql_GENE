-- 1. Criação do Banco de Dados
CREATE DATABASE db_rh_empresa;

USE db_rh_empresa;

-- 2. Criação da tabela de colaboradores
-- Atributos: ID, Nome, Cargo, Setor, Salário e Data de Inscrição
CREATE TABLE tb_colaboradores (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    setor VARCHAR(100) NOT NULL,
    salario DECIMAL(10, 2) NOT NULL,
    data_admissao DATE,
    PRIMARY KEY (id)
);

-- 3. Inserção de novos dados (5 registros diversificados)
INSERT INTO tb_colaboradores (nome, cargo, setor, salario, data_admissao) 
VALUES ("Ricardo Gomes", "Engenheiro de Dados", "TI", 6800.00, "2023-05-12");

INSERT INTO tb_colaboradores (nome, cargo, setor, salario, data_admissao) 
VALUES ("Maria Flor", "Recepcionista", "Administrativo", 1750.00, "2024-01-10");

INSERT INTO tb_colaboradores (nome, cargo, setor, salario, data_admissao) 
VALUES ("Theo Júlio", "Diretor de Operações", "Executivo", 9500.00, "2021-03-22");

INSERT INTO tb_colaboradores (nome, cargo, setor, salario, data_admissao) 
VALUES ("Lídia Helena", "Estagiária de Design", "Marketing", 1800.00, "2024-02-15");

INSERT INTO tb_colaboradores (nome, cargo, setor, salario, data_admissao) 
VALUES ("Hélio Neto", "Analista de Suporte", "TI", 2900.00, "2022-11-01");

-- 4. SELECT: Salário maior que 2000
SELECT * FROM tb_colaboradores WHERE salario > 2000;

-- 5. SELECT: Salário menor que 2000
SELECT * FROM tb_colaboradores WHERE salario < 2000;

-- 6. Atualização de registro
-- Simulando um ajuste salarial (dissídio ou promoção) para o cargo de Analista de Suporte
UPDATE tb_colaboradores SET salario = 3200.00 WHERE id = 5;

-- Verificação final
SELECT * FROM tb_colaboradores;