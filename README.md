# SQL Practice (SQLite)

Repo local para practicar SQL con SQLite, siguiendo un tutorial/curso módulo a módulo.

## Estructura

```
sql-practice/
├── db/                   # practice.db se genera localmente, no se versiona
├── schemas/              # CREATE TABLE de cada módulo del curso (NN_tema.sql)
├── queries/              # queries de práctica de cada módulo (NN_tema.sql)
├── .gitignore
└── README.md
```

## 1. Instalar sqlite3

Verificar si ya está instalado:

```bash
sqlite3 --version
```

Si no está instalado:

**Linux (Debian/Ubuntu/WSL2):**
```bash
sudo apt update && sudo apt install sqlite3
```

**Linux (Fedora/RHEL):**
```bash
sudo dnf install sqlite
```

**Linux (Arch):**
```bash
sudo pacman -S sqlite
```

**macOS** (suele venir preinstalado; si no, con Homebrew):
```bash
brew install sqlite3
```

**Windows:**
```powershell
winget install SQLite.SQLite
```
o descargar los binarios desde [sqlite.org](https://sqlite.org/download.html) y añadirlos al PATH.

## 2. Crear la base de datos vacía

```bash
sqlite3 db/practice.db "VACUUM;"
```

`VACUUM` fuerza a SQLite a escribir el archivo físicamente aunque no tenga tablas todavía.

## 3. Cargar un esquema nuevo

Cada módulo del curso tiene su propio archivo de esquema en `schemas/`. Para cargarlo en la base:

```bash
sqlite3 db/practice.db < schemas/NN_nombre.sql
```

Ejemplo:
```bash
sqlite3 db/practice.db < schemas/01_basico.sql
```

## 4. Abrir la base y correr queries

Modo interactivo:
```bash
sqlite3 db/practice.db
```

Dentro de la consola, para cargar un archivo de queries completo:
```
.read queries/01_basico.sql
```

Para salir: `.quit` o `Ctrl+D`.

## 5. Comandos útiles de sqlite3

Dentro de la consola interactiva:

| Comando | Qué hace |
|---|---|
| `.tables` | Lista todas las tablas |
| `.schema NOMBRE_TABLA` | Muestra el `CREATE TABLE` de una tabla |
| `.schema` | Muestra el esquema completo de la base |
| `.headers on` | Muestra nombres de columna en los resultados |
| `.mode column` | Formatea la salida en columnas alineadas |
| `.mode box` | Formato de tabla con bordes |
| `.read archivo.sql` | Ejecuta un archivo `.sql` |
| `.output archivo.txt` | Redirige la salida a un archivo |
| `.output stdout` | Vuelve a mostrar la salida en pantalla |
| `.quit` | Salir de la consola |

Combo típico al abrir la consola:
```
.headers on
.mode column
```

## Convención de nombres

Los archivos en `schemas/` y `queries/` siguen el patrón:

```
NN_tema.sql
```

Donde `NN` es un número de dos dígitos que indica el orden del curso (`01`, `02`, ...) y `tema` es una descripción corta del módulo (ej. `basico`, `joins`, `subqueries`). El nombre del archivo debe coincidir entre `schemas/` y `queries/` para el mismo módulo (ej. `schemas/02_joins.sql` y `queries/02_joins.sql`).

`db/practice.db` no se versiona (ver `.gitignore`) porque es un binario generado; solo se versionan los `.sql` de `schemas/` y `queries/`.