-- 1. Crie o banco de dados: db_curso_da_minha_vida
CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

-- 2. Crie a tabela tb_categorias (2 atributos além da PK)
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    area VARCHAR(255) NOT NULL,    -- Ex: Tecnologia, Negócios, Saúde
    plataforma VARCHAR(255) NOT NULL,       -- Ex: Web, Mobile, Presencial
    PRIMARY KEY (id)
);

-- 3. Crie a tabela tb_cursos (4 atributos além da PK)
CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    valor DECIMAL(10,2),
    carga_horaria INT,             -- Em horas
    instrutor VARCHAR(255) NOT NULL,
    categoria_id BIGINT,
    PRIMARY KEY (id),
    -- 4. Criar a Foreign Key da tb_categorias na tb_cursos
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- 5. Insira 5 registros na tabela tb_categorias
INSERT INTO tb_categorias (area, plataforma) VALUES 
('Desenvolvimento', 'Web'),
('Data Science', 'Web'),
('Gestão e Liderança', 'Mobile'),
('Design', 'Web'),
('Marketing Digital', 'Web');

-- 6. Insira 8 registros na tabela tb_cursos (com Chave Estrangeira)
INSERT INTO tb_cursos (nome, valor, carga_horaria, instrutor, categoria_id) VALUES 
('Java Full Stack', 1200.00, 400, 'Guanabara', 1),
('Python para Dados', 800.00, 120, 'Ana Maria', 2),
('Gestão de Projetos J.', 550.00, 60, 'Roberto Silva', 3),
('JavaScript Avançado', 450.00, 80, 'Juliana Costa', 1),
('UI/UX Design', 900.00, 100, 'Felipe Sales', 4),
('Excel para Negócios', 150.00, 40, 'Cláudio Rosa', 3),
('Spring Boot Expert', 1100.00, 150, 'Nelson Junior', 1),
('SEO e Tráfego Pago', 650.00, 50, 'Marta Souza', 5);

-- 7. SELECT: cursos cujo valor seja maior do que R$ 500,00
SELECT * FROM tb_cursos WHERE valor > 500.00;

-- 8. SELECT: cursos cujo valor esteja no intervalo R$ 600,00 e R$ 1000,00
SELECT * FROM tb_cursos WHERE valor BETWEEN 600.00 AND 1000.00;

-- 9. SELECT utilizando LIKE: cursos que possuam a letra J no nome
SELECT * FROM tb_cursos WHERE nome LIKE '%J%';

-- 10. SELECT utilizando INNER JOIN (unindo tb_cursos com tb_categorias)
SELECT tb_cursos.nome, tb_cursos.valor, tb_categorias.area 
FROM tb_cursos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_cursos.categoria_id;

-- 11. SELECT utilizando INNER JOIN: apenas cursos de uma categoria específica (Ex: Java/Desenvolvimento)
SELECT tb_cursos.nome, tb_cursos.valor, tb_categorias.area 
FROM tb_cursos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_cursos.categoria_id
WHERE tb_categorias.area = 'Desenvolvimento';