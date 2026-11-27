select customer_city, customer_state
from customers;

SELECT customer_city, customer_state
FROM customers
LIMIT 10;

SELECT customer_id, customer_city
FROM customers
WHERE customer_state = 'SP';

SELECT customer_city, customer_state
FROM customers
WHERE customer_state = 'SP'
ORDER BY customer_city ASC
LIMIT 50;

SELECT DISTINCT customer_state
FROM customers
ORDER BY customer_state;


-- LATIHAN
-- 1. Tampilkan 15 baris pertama dari customers, hanya kolom customer_city dan customer_state.

select customer_city, customer_state
from customers
limit 15;

-- 2. Tampilkan semua pelanggan dari state RJ, urut berdasarkan kota A-Z, ambil 20 baris.

select *
from customers
where customer_state = 'RJ'
order by customer_city asc 
limit 20;

-- 3. Ada berapa nilai customer_state yang unik? Tampilkan daftarnya, urut A-Z.

select (COUNT(distinct customer_state)) as state_unik
from customers
order by customer_state asc;

-- 4. Tampilkan kota-kota yang namanya diawali sao (huruf kecil semua) dari state SP, tanpa duplikat.

select distinct customer_city, customer_state
from customers 
where customer_city like 'sao%' and customer_state = 'SP';

-- 5. Tampilkan pelanggan dari state SP, RJ, atau MG, urut kota Z-A, ambil 10 baris. Pakai IN.

select * from customers
where customer_state in ('SP', 'RJ', 'MG')
order by customer_city desc 
limit 10;

