-- Criar o banco de dados
CREATE DATABASE biblioteca;

-- Depois de criar o banco,
-- conecte-se ao banco "biblioteca"
-- e execute o código abaixo.

CREATE TABLE alunos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE emprestimos (
    id SERIAL PRIMARY KEY,
    livro VARCHAR(100) NOT NULL,
    id_aluno INT NOT NULL,
    FOREIGN KEY (id_aluno) REFERENCES alunos(id)
);

-- Inserir 15 alunos
INSERT INTO alunos (nome) VALUES ('Ana');
INSERT INTO alunos (nome) VALUES ('Bruno');
INSERT INTO alunos (nome) VALUES ('Carla');
INSERT INTO alunos (nome) VALUES ('Diego');
INSERT INTO alunos (nome) VALUES ('Eduarda');
INSERT INTO alunos (nome) VALUES ('Felipe');
INSERT INTO alunos (nome) VALUES ('Gabriela');
INSERT INTO alunos (nome) VALUES ('Henrique');
INSERT INTO alunos (nome) VALUES ('Isabela');
INSERT INTO alunos (nome) VALUES ('João');
INSERT INTO alunos (nome) VALUES ('Larissa');
INSERT INTO alunos (nome) VALUES ('Marcos');
INSERT INTO alunos (nome) VALUES ('Natália');
INSERT INTO alunos (nome) VALUES ('Otávio');
INSERT INTO alunos (nome) VALUES ('Patrícia');

-- Inserir 10 empréstimos (5 alunos não terão empréstimo)
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Harry Potter', 1);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Percy Jackson', 2);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('O Pequeno Príncipe', 3);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Dom Casmurro', 4);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('A Culpa é das Estrelas', 5);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Diário de um Banana', 6);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Jogos Vorazes', 7);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('O Hobbit', 8);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Matilda', 9);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Capitães da Areia', 10);

-- Os alunos 11, 12, 13, 14 e 15 não pegaram nenhum livro.
