CREATE TABLE IF NOT EXISTS Restaurant (

name TEXT,

neighborhood TEXT,

cuisine TEXT,

review REAL,

price TEXT,

health TEXT

);

-- Insert data

INSERT INTO Restaurant (name, neighborhood, cuisine, review, price, health)

VALUES

('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),

('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),

('Pocha', 'Midtown', 'Pizza', 4.0, '$$$', 'B'),

('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),

('Minca', 'Downtown', 'American', 4.6, '$$$', ''),

('Marea', 'Chinatown', 'Chinese', 3.0, '$$', ''),

('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),

('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$', 'A'),

('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');

-- 1. select distinct value from the column neighborhood
select distinct neighborhood from Restaurant;
-- 2. select distinct value from the column cuisine
select distinct cuisine from Restaurant;

--3. select all from Restaurant where cuisine = 'Chinese'
select * from Restaurant where cuisine='Chinese';

--4. select all from Restaurant where review >= 4.0
select * from Restaurant where review >=4.0;

--5. select all from Restaurant where cuisine = 'Italian' and price in ('$$', '$$$')
select * from Restaurant where cuisine ='Italian' and price in ('$$', '$$$');

--6. select all from Restaurant where price = '$$$'

select * from Restaurant where price ='$$$';

--7. select all from Restaurant where name is Candy (second name);
select * from Restaurant where name like '%Candy%';

--8. select all from Restaurant where neighborhood IN ('Midtown', 'Downtown', 'Chinatown');
 select * from Restaurant where neighborhood IN ('Midtown', 'Downtown', 'Chinatown');


-- 9) select all from Restaurant where health = '' or health is null
select * from Restaurant where health ='' or health is null;
-- 10) select all from Restaurant order by review desc and limit should be 4;
select * from Restaurant order by review desc limit 4;