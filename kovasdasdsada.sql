-- ============================================================
-- Könyves adatbázis
-- Ezt a fájlt importáld MySQL Workbench-ben vagy parancssorból!
-- ============================================================

DROP DATABASE IF EXISTS bookstore;
CREATE DATABASE bookstore
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_hungarian_ci;
USE bookstore;

-- ============================================================
-- TÁBLÁK LÉTREHOZÁSA
-- ============================================================

CREATE TABLE categories (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL COMMENT 'Kategória neve'
) COMMENT = 'Könyvkategóriák';

CREATE TABLE publishers (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL COMMENT 'Kiadó neve',
  city VARCHAR(80) COMMENT 'Székhely város',
  founded_year INT COMMENT 'Alapítás éve',
  website VARCHAR(150) COMMENT 'Weboldal cím'
) COMMENT = 'Könyvkiadók';

CREATE TABLE authors (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL COMMENT 'Keresztnév',
  last_name VARCHAR(60) NOT NULL COMMENT 'Vezetéknév',
  birth_year INT COMMENT 'Születési év',
  death_year INT COMMENT 'Halálozási év (NULL ha él)',
  nationality VARCHAR(40) COMMENT 'Nemzetiség',
  is_alive BOOLEAN DEFAULT TRUE COMMENT 'Él-e még'
) COMMENT = 'Szerzők';

CREATE TABLE books (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL COMMENT 'Könyv címe',
  author_id INT UNSIGNED NOT NULL COMMENT 'Szerző azonosító',
  publisher_id INT UNSIGNED NOT NULL COMMENT 'Kiadó azonosító',
  category_id INT UNSIGNED NOT NULL COMMENT 'Kategória azonosító',
  publish_year INT NOT NULL COMMENT 'Kiadás éve',
  pages INT COMMENT 'Oldalak száma',
  price INT COMMENT 'Ár (Ft)',
  stock INT DEFAULT 0 COMMENT 'Raktárkészlet (db)',
  rating DECIMAL(3,2) COMMENT 'Értékelés (1.00-5.00)',
  is_bestseller BOOLEAN DEFAULT FALSE COMMENT 'Bestseller-e',

  CONSTRAINT fk_books_author
    FOREIGN KEY (author_id) REFERENCES authors(id),
  CONSTRAINT fk_books_publisher
    FOREIGN KEY (publisher_id) REFERENCES publishers(id),
  CONSTRAINT fk_books_category
    FOREIGN KEY (category_id) REFERENCES categories(id)
) COMMENT = 'Könyvek';

-- ============================================================
-- MINTAADATOK FELTÖLTÉSE
-- ============================================================

-- Kategóriák (12 db)
INSERT INTO categories (name) VALUES
  ('regény'), ('krimi'), ('sci-fi'), ('fantasy'),
  ('történelmi'), ('ismeretterjesztő'), ('romantikus'),
  ('horror'), ('ifjúsági'), ('vers'), ('dráma'), ('novella');

-- Kiadók (10 db)
INSERT INTO publishers (name, city, founded_year, website) VALUES
  ('Móra Könyvkiadó', 'Budapest', 1957, 'www.mora.hu'),
  ('Magvető Kiadó', 'Budapest', 1955, 'www.magveto.hu'),
  ('Libári Kiadó', 'Budapest', 2005, 'www.libri.hu'),
  ('Helikon Kiadó', 'Budapest', 1957, 'www.helikonkiado.hu'),
  ('Európa Könyvkiadó', 'Budapest', 1946, 'www.europakiado.hu'),
  ('Jelenkor Kiadó', 'Budapest', 1957, 'www.jelenkor.hu'),
  ('Penguin Books', 'London', 1935, 'www.penguin.co.uk'),
  ('HarperCollins', 'New York', 1989, 'www.harpercollins.com'),
  ('Bloomsbury', 'London', 1986, 'www.bloomsbury.com'),
  ('Scribner', 'New York', 1846, 'www.simonandschuster.com');

-- Szerzők (18 db)
INSERT INTO authors (first_name, last_name, birth_year, death_year, nationality, is_alive) VALUES
  ('Jókai', 'Mór', 1825, 1904, 'magyar', FALSE),
  ('Miklós', 'Mészöly', 1921, 2001, 'magyar', FALSE),
  ('Imre', 'Kertész', 1929, 2016, 'magyar', FALSE),
  ('Magda', 'Szabó', 1917, 2007, 'magyar', FALSE),
  ('Péter', 'Esterházy', 1950, 2016, 'magyar', FALSE),
  ('Sándor', 'Márai', 1900, 1989, 'magyar', FALSE),
  ('Agatha', 'Christie', 1890, 1976, 'brit', FALSE),
  ('J.K.', 'Rowling', 1965, NULL, 'brit', TRUE),
  ('George', 'Orwell', 1903, 1950, 'brit', FALSE),
  ('Ernest', 'Hemingway', 1899, 1961, 'amerikai', FALSE),
  ('Gabriel', 'García Márquez', 1927, 2014, 'kolumbiai', FALSE),
  ('Haruki', 'Murakami', 1949, NULL, 'japán', TRUE),
  ('Stephen', 'King', 1947, NULL, 'amerikai', TRUE),
  ('J.R.R.', 'Tolkien', 1892, 1973, 'brit', FALSE),
  ('Péter', 'Nádas', 1942, NULL, 'magyar', TRUE),
  ('László', 'Krasznahorkai', 1954, NULL, 'magyar', TRUE),
  ('Ferenc', 'Molnár', 1878, 1952, 'magyar', FALSE),
  ('Géza', 'Gárdonyi', 1863, 1922, 'magyar', FALSE);

-- Könyvek (31 db)
INSERT INTO books (title, author_id, publisher_id, category_id, publish_year, pages, price, stock, rating, is_bestseller) VALUES
  ('Az arany ember', 1, 4, 1, 1872, 480, 2990, 35, 4.72, TRUE),
  ('A kőszívű ember fiai', 1, 4, 5, 1869, 620, 3290, 28, 4.85, TRUE),
  ('Sorstalanság', 3, 2, 1, 1975, 320, 3490, 42, 4.91, TRUE),
  ('Az ajtó', 4, 2, 1, 1987, 280, 2890, 55, 4.88, TRUE),
  ('Harmonia caelestis', 5, 2, 1, 2000, 690, 4990, 18, 4.65, FALSE),
  ('Freskó', 4, 6, 1, 1959, 350, 2590, 38, 4.45, FALSE),
  ('Esti Kornél', 6, 4, 1, 1933, 310, 3190, 22, 4.78, TRUE),
  ('Egy polgár vallomásai', 6, 4, 1, 1934, 480, 3590, 30, 4.82, TRUE),
  ('A Pál utcai fiúk', 17, 1, 9, 1906, 210, 1890, 120, 4.93, TRUE),
  ('Egri csillagok', 18, 1, 5, 1899, 560, 2490, 95, 4.90, TRUE),
  ('Murder on the Orient Express', 7, 7, 2, 1934, 274, 3890, 40, 4.76, TRUE),
  ('And Then There Were None', 7, 7, 2, 1939, 312, 3690, 33, 4.82, TRUE),
  ('Harry Potter and the Philosopher''s Stone', 8, 9, 4, 1997, 332, 4290, 200, 4.95, TRUE),
  ('Harry Potter and the Chamber of Secrets', 8, 9, 4, 1998, 360, 4290, 180, 4.89, TRUE),
  ('Harry Potter and the Prisoner of Azkaban', 8, 9, 4, 1999, 468, 4590, 165, 4.92, TRUE),
  ('1984', 9, 7, 3, 1949, 328, 2990, 85, 4.94, TRUE),
  ('Animal Farm', 9, 7, 3, 1945, 112, 2290, 60, 4.78, FALSE),
  ('The Old Man and the Sea', 10, 10, 1, 1952, 127, 2790, 48, 4.71, TRUE),
  ('A Farewell to Arms', 10, 10, 1, 1929, 332, 3290, 25, 4.55, FALSE),
  ('Száz év magány', 11, 5, 1, 1967, 468, 3990, 38, 4.96, TRUE),
  ('Kafka a tengerparton', 12, 5, 1, 2002, 480, 4290, 52, 4.68, FALSE),
  ('Norvég erdő', 12, 5, 1, 1987, 400, 3890, 45, 4.73, TRUE),
  ('Ragyogás', 13, 8, 8, 1977, 688, 4590, 35, 4.81, TRUE),
  ('Az', 13, 8, 8, 1986, 1138, 5990, 28, 4.76, TRUE),
  ('A Gyűrűk Ura: A Gyűrű Szövetsége', 14, 5, 4, 1954, 576, 4990, 90, 4.97, TRUE),
  ('A Gyűrűk Ura: A két torony', 14, 5, 4, 1954, 448, 4790, 75, 4.95, TRUE),
  ('A Gyűrűk Ura: A király visszatér', 14, 5, 4, 1955, 624, 5290, 70, 4.96, TRUE),
  ('Emlékiratok könyve', 15, 6, 1, 1986, 980, 5490, 8, 4.58, FALSE),
  ('Sátántangó', 16, 2, 1, 1985, 312, 3290, 12, 4.61, FALSE),
  ('Szerelem', 11, 5, 7, 1985, 180, 2290, 15, 4.50, FALSE),
  ('Az élő sebész', 18, 1, 5, 1901, 280, 2190, 40, 4.20, FALSE);

-- ============================================================
-- Az adatbázis készen áll a feladatok megoldására!
-- ============================================================