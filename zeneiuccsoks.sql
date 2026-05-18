
-- 1
insert into genres (name) values
('country'),
('latin'),
('gospel');


-- 2
insert into albums (title, artist_id, label_id, genre_id, release_year, tracks, price, stock, rating, is_platinum) VALUES
('Budapesti búcsúkoncert', 1, 4, 1, 1999, 16, 3290, 45, 4.80, TRUE),
('Curtain Call', 10, 1, 3, 2005, 17, 3890, 95, 4.76, TRUE);

-- 3
select title, price, rating from albums where price > 3000 and rating >= 4.80 order by rating desc limit 5;

-- 4
select count(a.id) as albumok_szama, round(avg(a.rating), 2) as atlag_ertekeles, sum(stock) as osszes_keszlet from albums a 
join genres g on a.genre_id = g.id group by g.name having count(a.id) >= 3 order by albumok_szama desc;

-- 5
select title, concat(ar.first_name,' ', ar.last_name) as eloado_nev, l.name as kiado, g.name as mufaj from albums a
join artists ar on a.artist_id = ar.id join labels l on a.label_id = l.id join genres g on a.genre_id = g.id 
where a.release_year > 2000 or a.rating > 4.90
order by ar.first_name, a.release_year;

-- 6
update albums set price = round(price * 1.25,0) where rating >= 4.85 and is_platinum = true;

-- 7
update albums set stock = stock + 50 where stock < 20 and release_year > 1990;

-- 8
-- alter table albums 
-- add column catalog_number varchar(20) unique comment 'Katalógusszám',
-- modify column rating decimal(4,2);

-- 9
-- delete from albums where release_year < 1970 and stock < 30;

-- 10
delete artists from artists left join albums a on artists.id = a.artist_id where a.id is null ;

-- teszt hogy mukodott e 10-es delete fuggveny
select a.first_name as keresztneve, count(al.title) as albumjainak_szama from albums al join artists a on al.artist_id = a.id 
group by a.first_name order by count(al.title) asc;