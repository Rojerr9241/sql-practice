-- Ejemplo mínimo de esquema: tabla de autores y libros

CREATE TABLE authors (
    id   INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE books (
    id        INTEGER PRIMARY KEY,
    title     TEXT NOT NULL,
    author_id INTEGER REFERENCES authors(id)
);

INSERT INTO authors (id, name) VALUES
    (1, 'Gabriel Garcia Marquez'),
    (2, 'Jorge Luis Borges');

INSERT INTO books (id, title, author_id) VALUES
    (1, 'Cien años de soledad', 1),
    (2, 'Ficciones', 2);
