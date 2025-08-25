--LeetCode SQL #570. Managers with at Least 5 Direct Reports
--id is the primary key column for this table.
--Each row of this table indicates the name of an employee, their department, and the id of their manager.
--If managerId is null, then the employee does not have a manager.
--No employee will be the manager of themself.
--Write an SQL query to report the managers with at least five direct reports.

CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    department VARCHAR(255),
    managerId INT
);

INSERT INTO Employee (id, name, department, managerId) VALUES
(101, 'John', 'A', NULL),
(102, 'Dan', 'A', 101),
(103, 'James', 'A', 101),
(104, 'Amy', 'A', 101),
(105, 'Anne', 'A', 101),
(106, 'David', 'A', 101),
(107, 'Mary', 'B', NULL),
(108, 'Peter', 'B', 107),
(109, 'Sarah', 'B', 107),
(110, 'Tom', 'B', 107),
(111, 'Emily', 'B', 107);

--steps
--use self join. e1-managertbl. e2-emptbl. join emp tbl with mgr tbl on e1.id = e2.managerid
select e2.name as emp_name,e1.name as mgr_name
from employee e1 
join employee e2 on e1.id = e2.managerid


--final
select e1.name as mgr_name,count(*) as no_of_rep 
from employee e1 
join employee e2 on e1.id = e2.managerid
group by e1.name
having count(*)>=5