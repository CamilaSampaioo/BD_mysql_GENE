-- 1. Criação do Banco de Dados 
CREATE DATABASE IF NOT EXISTS db_escola;
USE db_escola;

-- 2. Criação da tabela (Mantendo a estrutura de 5 atributos + ID)
CREATE TABLE IF NOT EXISTS tb_estudantes (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    idade INT,
    turma VARCHAR(50) NOT NULL,
    nota DECIMAL(3, 1) NOT NULL,
    status_matricula VARCHAR(20) NOT NULL,
    PRIMARY KEY (id)
);

-- 3. Inserção de Novos Dados (8 registros)
INSERT INTO tb_estudantes (nome, idade, turma, nota, status_matricula) 
VALUES ('Felipe Albuquerque', 15, '1A', 9.2, 'Ativo'),
       ('Giovanna Moraes', 16, '1A', 6.4, 'Ativo'),
       ('Henrique Viana', 15, '1B', 7.0, 'Ativo'),
       ('Isadora Castelo', 16, '1B', 8.7, 'Ativo'),
       ('Kauan Oliveira', 17, '2A', 5.2, 'Ativo'),
       ('Letícia Brandt', 17, '2A', 7.9, 'Trancado'),
       ('Murilo Peixoto', 16, '2B', 6.1, 'Ativo'),
       ('Natália Guerra', 15, '2B', 9.5, 'Ativo');

-- 4. SELECT: Estudantes com nota MAIOR que 7.0
SELECT * FROM tb_estudantes WHERE nota > 7.0;

-- 5. SELECT: Estudantes com nota MENOR que 7.0
SELECT * FROM tb_estudantes WHERE nota < 7.0;

-- 6. Atualização de Registro
-- Simulando o retorno de um aluno que estava com a matrícula trancada
UPDATE tb_estudantes SET status_matricula = 'Ativo' WHERE id = 6;

-- Verificação final
SELECT * FROM tb_estudantes;