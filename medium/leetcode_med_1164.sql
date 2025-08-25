--(product_id, change_date) is the primary key (combination of columns with unique values) of this table.
--Each row of this table indicates that the price of some product was changed to a new price at some date.
--Initially, all products have price 10.

--Write a solution to find the prices of all products on the date 2019-08-16.Return the result table in any order.

CREATE TABLE Products (
    product_id INT,
    new_price INT,
    change_date DATE,
    PRIMARY KEY (product_id, change_date)
);

INSERT INTO Products (product_id, new_price, change_date) VALUES
(1, 20, '2019-08-14'),
(1, 30, '2019-08-15'),
(1, 35, '2019-08-16'),
(2, 15, '2019-08-15'),
(2, 25, '2019-08-17'),
(3, 10, '2019-08-10');

--solution
with prev_max_price as
(
	SELECT product_id,max(change_date) as pre_max_date
	FROM products
	where change_date <= '2019-08-16'
	group by product_id
	order by product_id
)

select p.product_id,p.new_price
from products p
--p.change_date = pmp.pre_max_date - to find the max or next max date instead of pick all dates for product
join prev_max_price as pmp on p.product_id = pmp.product_id and p.change_date = pmp.pre_max_date
union all
select product_id,10 as new_price from products where product_id not in (select product_id from prev_max_price)


	