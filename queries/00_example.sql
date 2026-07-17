-- Ejemplo mínimo de queries de práctica

-- 1. Seleccionar todos los libros con el nombre de su autor (JOIN simple)
SELECT b.title, a.name
FROM books b
JOIN authors a ON b.author_id = a.id;

-- 2. Contar cuántos libros tiene cada autor
SELECT a.name, COUNT(*) AS total_books
FROM authors a
JOIN books b ON b.author_id = a.id
GROUP BY a.name;

-- 3. Filtrar autores cuyo nombre empiece por "J"
SELECT * FROM authors WHERE name LIKE 'J%';