# ATIVIDADE – JOIN NA BIBLIOTECA DA ESCOLA

**Autor:** Victor Marra

## PARTE 1 – MONTAR O BANCO

```sql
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
```

## PARTE 2 – CONSULTAS

### 1) Mostre todos os dados de cada tabela (uma consulta para cada).

```sql
SELECT * FROM alunos;
```

```sql
SELECT * FROM emprestimos;
```

### 2) Usando INNER JOIN, mostre o nome do aluno e o livro que ele pegou.

```sql
SELECT alunos.nome, emprestimos.livro
FROM alunos
INNER JOIN emprestimos ON alunos.id = emprestimos.id_aluno;
```

**Resposta:** Os alunos que não apareceram foram Larissa, Marcos, Natália, Otávio e Patrícia. Eles não apareceram porque o INNER JOIN só mostra os registros que têm correspondência nas duas tabelas, ou seja, só aparecem os alunos que têm empréstimo.

### 3) Usando LEFT JOIN, mostre TODOS os alunos e o livro de cada um.

```sql
SELECT alunos.nome, emprestimos.livro
FROM alunos
LEFT JOIN emprestimos ON alunos.id = emprestimos.id_aluno;
```

**Resposta:** Para quem não pegou nenhum livro, apareceu NULL na coluna livro.

### 4) A bibliotecária quer saber quem NUNCA pegou livro.

Escreva a consulta que mostra só esses alunos.

```sql
SELECT alunos.nome
FROM alunos
LEFT JOIN emprestimos ON alunos.id = emprestimos.id_aluno
WHERE emprestimos.id_aluno IS NULL;
```

**Resposta:** Essa consulta mostra só os alunos que nunca pegaram livro, que são Larissa, Marcos, Natália, Otávio e Patrícia.

### 5) Tente registrar um empréstimo para o aluno 50:

```sql
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Turma da Mônica', 50);
```

**Resposta:** Deu erro. Isso aconteceu porque o aluno 50 não existe na tabela alunos, e a coluna id_aluno é uma chave estrangeira que só aceita valores que já existem no id da tabela alunos. Por isso, o banco não deixa cadastrar esse empréstimo.
