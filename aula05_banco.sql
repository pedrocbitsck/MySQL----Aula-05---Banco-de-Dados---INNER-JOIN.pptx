-- BANCO COMPLETO PARA AULA 05 (FOREIGN KEY, JOIN, ALIAS)

CREATE DATABASE aula05
DEFAULT CHARACTER SET utf8
DEFAULT COLLATE utf8_general_ci;

USE aula05;

-- ============================
-- CENÁRIO 1 — DESENHOS
-- ============================

CREATE TABLE desenhos (
    id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    criador VARCHAR(50),
    ano_lancamento YEAR,
    PRIMARY KEY (id)
) DEFAULT CHARSET=utf8;

CREATE TABLE personagens (
    id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    idade INT,
    desenho_id INT,
    PRIMARY KEY (id),
    FOREIGN KEY (desenho_id) REFERENCES desenhos(id)
) DEFAULT CHARSET=utf8;

-- ============================
-- CENÁRIO 2 — MÚSICA
-- ============================

CREATE TABLE artistas (
    id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    genero VARCHAR(30),
    PRIMARY KEY (id)
) DEFAULT CHARSET=utf8;

CREATE TABLE albuns (
    id INT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(60) NOT NULL,
    ano_lancamento YEAR,
    artista_id INT,
    PRIMARY KEY (id),
    FOREIGN KEY (artista_id) REFERENCES artistas(id)
) DEFAULT CHARSET=utf8;

-- ============================
-- CENÁRIO 3 — LIVROS
-- ============================

CREATE TABLE autores (
    id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    nacionalidade VARCHAR(30),
    PRIMARY KEY (id)
) DEFAULT CHARSET=utf8;

CREATE TABLE livros (
    id INT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(60) NOT NULL,
    genero VARCHAR(30),
    autor_id INT,
    PRIMARY KEY (id),
    FOREIGN KEY (autor_id) REFERENCES autores(id)
) DEFAULT CHARSET=utf8;

