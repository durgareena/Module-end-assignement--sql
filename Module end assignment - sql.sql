create database if not exists purchase;
use purchase;

create table learners(
learner_id int primary key,
full_name varchar(50) ,
country varchar(50)
);

create table courses(
course_id int primary key ,
course_name varchar(100),
category varchar(100),
unit_price decimal(10,4)
);

create table purchases(
purchase_id int primary key,
learners_id int,
foreign key(learners_id) references learners(learner_id),
course_id int,
foreign key(course_id) references courses(course_id),
quantity int,
purchase_date date
);


insert into learners(learner_id, full_name, country)
values
(1, 'Arun Kumar', 'India'),
(2, 'Priya Sharma', 'India'),
(3, 'Durga Moorthy', 'USA'),
(4, 'mani maran', 'UK'),
(5, 'aishwarya', 'India');


insert into courses (course_id, course_name, category, unit_price)
values
(101, 'Python', 'Programming', 499.00),
(102, 'web development', 'Development', 799.00),
(103, 'Data Science', 'Analytics', 999.00),
(104, 'UI UX Design', 'Design', 599.00),
(105, 'SQL for Beginners', 'Database', 399.00);


INSERT INTO purchases (purchase_id, learners_id, course_id, quantity, purchase_date)
VALUES
(1001, 1, 101, 1, '2026-11-01'),
(1002, 2, 102, 1, '2026-11-02'),
(1003, 3, 103, 2, '2026-11-03'),
(1004, 1, 105, 1, '2026-11-04'),
(1005, 4, 104, 1, '2026-11-05'),
(1006, 5, 101, 2, '2026-11-06'),
(1007, 2, 103, 1, '2026-11-07'),
(1008, 3, 102, 1, '2026-11-08');

select l.full_name AS Learner_Name,
	   c.course_name AS Course_Name,
       c.category AS Category,
       p.quantity AS Quantity,
       format(c.unit_price * p.quantity,2) AS Total_amount,
       p.purchase_date AS Purchase_date
from purchases p
inner join courses c
	on c.course_id = p.course_id
inner join learners l
	on l.learner_id = p.learners_id
order by (c.unit_price * p.quantity) DESC;



SELECT
    l.full_name AS Learner_Name,
    c.course_name AS Course_Name,
    c.category AS Category,
    p.quantity AS Quantity,
    FORMAT(c.unit_price * p.quantity, 2) AS Total_Amount,
    p.purchase_date AS Purchase_Date
FROM learners l
LEFT JOIN purchases p
    ON l.learner_id = p.learners_id
LEFT JOIN courses c
    ON p.course_id = c.course_id
ORDER BY (c.unit_price * p.quantity) DESC;


select l.full_name AS Learner_Name,
	   c.course_name AS Course_Name,
       c.category AS Category,
       p.quantity AS Quantity,
       format(c.unit_price * p.quantity,2) AS Total_amount,
       p.purchase_date AS Purchase_date
from purchases p
right join courses c
	on c.course_id = p.course_id
left join learners l
	on l.learner_id = p.learners_id
order by (c.unit_price * p.quantity) DESC;


select l.full_name,
	   sum(c.unit_price * p.quantity) AS total_amount,
       l.country
from learners l
left join purchases p
on l.learner_id=p.learners_id
left join courses c
on c.course_id=p.course_id
group by l.full_name,
         l.country;
         
SELECT
    c.course_id,
    c.course_name,
    SUM(p.quantity) AS Total_Quantity
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY
    c.course_id,
    c.course_name
ORDER BY Total_Quantity DESC
LIMIT 3;

select c.category AS Category,
       sum(c.unit_price * p.quantity) AS total_revenue,
       count(distinct p.learners_id) AS count_of_learners
from courses c 
inner join purchases p
	on c.course_id=p.course_id
group by Category;

select l.learner_id,
	   l.full_name,
       count(c.category) as count_of_category
from learners l 
inner join purchases p 
	  on l.learner_id=p.learners_id
inner join courses c
	  on p.course_id = c.course_id
group by l.learner_id,
         l.full_name
having count(distinct c.category) > 1;

select
    c.course_id,
    c.course_name,
    c.category,
    c.unit_price
from courses c
left join purchases p
    on c.course_id = p.course_id
where p.course_id IS NULL;


SELECT
    l.learner_id,
    l.full_name,
    SUM(c.unit_price * p.quantity) AS Total_Spending
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learners_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY
    l.learner_id,
    l.full_name
HAVING Total_Spending >
(
    SELECT AVG(Learner_Spending)
    FROM (
        SELECT
            SUM(c.unit_price * p.quantity) AS Learner_Spending
        FROM purchases p
        INNER JOIN courses c
            ON p.course_id = c.course_id
        GROUP BY p.learners_id
    ) AS Average_Spending
);


SELECT
    course_id,
    course_name,
    category,
    unit_price
FROM courses
WHERE unit_price > ANY
(
    SELECT unit_price
    FROM courses
    WHERE category = 'Programming'
);


SELECT
    l.learner_id,
    l.full_name,
    l.country,
    SUM(c.unit_price * p.quantity) AS Total_Spending
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY
    l.learner_id,
    l.full_name,
    l.country
HAVING SUM(c.unit_price * p.quantity) >
(
    SELECT AVG(Country_Spending)
    FROM
    (
        SELECT
            l2.learner_id,
            SUM(c2.unit_price * p2.quantity) AS Country_Spending
        FROM learners l2
        INNER JOIN purchases p2
            ON l2.learner_id = p2.learner_id
        INNER JOIN courses c2
            ON p2.course_id = c2.course_id
        WHERE l2.country = l.country
        GROUP BY l2.learner_id
    ) AS Country_Average
);


WITH Learner_Spending AS
(
    SELECT
        l.learner_id,
        l.full_name,
        SUM(c.unit_price * p.quantity) AS Total_Spending
    FROM learners l
    INNER JOIN purchases p
        ON l.learner_id = p.learners_id
    INNER JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY
        l.learner_id,
        l.full_name
)
SELECT *
FROM Learner_Spending
WHERE Total_Spending > 10000;


WITH Learner_Spending AS
(
    SELECT
        l.learner_id,
        l.full_name,
        SUM(c.unit_price * p.quantity) AS Total_Spending
    FROM learners l
    INNER JOIN purchases p
        ON l.learner_id = p.learners_id
    INNER JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY
        l.learner_id,
        l.full_name
)
SELECT
    learner_id,
    full_name,
    Total_Spending,
    CASE
        WHEN Total_Spending > 15000 THEN 'High Value'
        WHEN Total_Spending >= 8000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Learner_Category
FROM Learner_Spending;


SELECT
    c.course_id,
    c.course_name,
    c.category,
    COALESCE(COUNT(p.purchase_id), 0) AS Purchase_Count
FROM courses c
LEFT JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY
    c.course_id,
    c.course_name,
    c.category;
    
    
CREATE VIEW category_performance_view AS
SELECT
    c.category,
    SUM(c.unit_price * p.quantity) AS Total_Revenue,
    COUNT(p.purchase_id) AS Number_Of_Purchases,
    AVG(c.unit_price * p.quantity) AS Average_Revenue_Per_Purchase
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.category;
SELECT * FROM category_performance_view;
