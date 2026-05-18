insert into categories (name) values
('lifestyle'),
('útleírás'),
('filozófia');

insert into books (title, author_id, publisher_id, category_id, publish_year, pages, price, stock, rating, is_bestseller) values
('A hobbit', 14, 5, 4, 1937, 310, 3690, 60, 4.88, TRUE),
('The Shining', 13, 8, 8, 1977, 447, 3990, 42, 4.79, TRUE);

select title, price, rating from books where price > 3000 and rating > 4.80 and is_bestseller = true order by rating desc limit 5 ;


select c.name as kategoriak, count(b.id) as konyvek_szama, round(avg(b.rating),2) as atlag_ertekeles, 
sum(b.stock) as osszes_keszlet from categories c 
join books b on c.id = b.category_id 
group by c.id having count(b.id) >= 3 order by konyvek_szama desc;


select concat(a.first_name,' ',a.last_name) as szerzo_nev, b.title , b.rating, p.name as kiado , k.name as kategoria from books b
join authors a on b.author_id = a.id join publishers p on b.publisher_id = p.id join categories k on b.category_id = k.id 
where b.publish_year > 2000 or b.rating > 4.90 order by a.first_name, b.publish_year;


update books set price = round(price* 1.25,0)
where rating >= 4.85 order by price;


update books set stock = price + 50
where price < 20 and publish_year > 1990;

-- alter table books add column isbn varchar(20) unique comment 'ISBN',
-- modify column rating decimal(4,2);

-- delete from books where publish_year < 1940 and stock < 30;

delete authors from books b join authors a on b.author_id = a.id where a.id NOT EXISTS;