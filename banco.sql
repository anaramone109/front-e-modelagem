-- DER (RESUMO)
-- Autores (1:N) Livros
-- Livros (1:N) Emprestimos

CREATE TABLE Autores (
    id_autor INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50)
);

CREATE TABLE Livros (
    id_livro INT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    ano_publicacao INT,
    id_autor INT,
    FOREIGN KEY (id_autor) REFERENCES Autores(id_autor)
);

CREATE TABLE Emprestimos (
    id_emprestimo INT PRIMARY KEY,
    id_livro INT,
    id_autor INT,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    FOREIGN KEY (id_livro) REFERENCES Livros(id_livro),
    FOREIGN KEY (id_autor) REFERENCES Autores(id_autor)
);

INSERT INTO Autores VALUES (1, 'Machado de Assis', 'Brasileiro');
INSERT INTO Autores VALUES (2, 'Clarice Lispector', 'Brasileira');
INSERT INTO Autores VALUES (3, 'George Orwell', 'Britânico');

INSERT INTO Livros VALUES (1, 'Dom Casmurro', 1899, 1);
INSERT INTO Livros VALUES (2, 'A Hora da Estrela', 1977, 2);
INSERT INTO Livros VALUES (3, '1984', 1949, 3);

INSERT INTO Emprestimos VALUES (1, 1, 1, '2026-04-01', NULL);
INSERT INTO Emprestimos VALUES (2, 2, 2, '2026-04-02', NULL);
INSERT INTO Emprestimos VALUES (3, 3, 3, '2026-04-03', NULL);

UPDATE Autores SET nome = 'Machado de Assis (Atualizado)' WHERE id_autor = 1;

UPDATE Emprestimos SET data_devolucao = '2026-04-10' WHERE id_emprestimo = 1;

DELETE FROM Emprestimos WHERE id_emprestimo = 3;

SELECT * FROM Livros;

SELECT Livros.titulo, Autores.nome
FROM Livros
JOIN Autores ON Livros.id_autor = Autores.id_autor;

SELECT * FROM Emprestimos;
