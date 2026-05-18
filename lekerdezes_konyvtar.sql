-- a feladat
select * from books where language = 'magyar';

-- b feladat
select * from books where genre = 'fantasy' order by title asc;

-- c feladat
select * from books order by price desc limit 3;

-- d feladat
select * from books where published_year between 1950 and 2000 order by published_year asc;

-- e feladat
select * from books where title like '%The%';

-- f feladat
select * from books where language = 'angol' and rating >= 9.0 order by rating desc;

-- g feladat
select * from books where genre = 'dystopia' or genre = 'scifi';

-- h feladat
select * from books where price between 3000 and 4500 and pages >= 250 order by price asc; 

-- i feladat
select * from books where language = 'magyar' and title like '%A%' order by title asc;

-- j feladat
select * from books where pages > 300 or rating >= 9.0 order by rating desc limit 5;