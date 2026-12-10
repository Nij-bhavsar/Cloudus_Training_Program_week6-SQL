CREATE DATABASE fresher_db;
USE fresher_db;

CREATE TABLE users (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  role VARCHAR(20) NOT NULL,
  joined_on DATE NOT NULL
);

CREATE TABLE projects (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  client VARCHAR(100),
  start_date DATE NOT NULL
);

CREATE TABLE tasks (
  id INT PRIMARY KEY,
  project_id INT NOT NULL,
  assigned_to INT,
  title VARCHAR(200) NOT NULL,
  status VARCHAR(20) NOT NULL,
  priority VARCHAR(10) NOT NULL,
  estimated_hours INT NOT NULL,
  due_date DATE,
  created_at DATE NOT NULL,
  FOREIGN KEY (project_id) REFERENCES projects(id),
  FOREIGN KEY (assigned_to) REFERENCES users(id)
);

INSERT INTO users VALUES
(1, 'Aarav Shah', 'aarav@example.com', 'developer', '2026-01-10'),
(2, 'Diya Patel', 'diya@example.com', 'developer', '2026-02-01'),
(3, 'Kabir Mehta', 'kabir@example.com', 'tester', '2026-02-15'),
(4, 'Isha Desai', 'isha@example.com', 'designer', '2026-03-01'),
(5, 'Rohan Joshi', 'rohan@example.com', 'developer', '2026-03-20'),
(6, 'Meera Iyer', 'meera@example.com', 'manager', '2025-11-05'),
(7, 'Arjun Nair', 'arjun@example.com', 'tester', '2026-04-12');

INSERT INTO projects VALUES
(1, 'Shop Website', 'Green Mart', '2026-01-15'),
(2, 'School App', 'Sunrise School', '2026-03-01'),
(3, 'HR Portal', NULL, '2026-04-10'),
(4, 'Travel Blog', 'Wander Co', '2026-06-01');

INSERT INTO tasks VALUES
(1, 1, 1, 'Set up project repo', 'done', 'high', 2, '2026-01-20', '2026-01-15'),
(2, 1, 4, 'Design home page', 'done', 'high', 8, '2026-01-30', '2026-01-16'),
(3, 1, 1, 'Build product list page', 'done', 'medium', 12, '2026-02-15', '2026-01-25'),
(4, 1, 2, 'Add cart feature', 'in_progress', 'high', 16, '2026-03-10', '2026-02-10'),
(5, 1, 3, 'Test checkout flow', 'todo', 'high', 6, '2026-03-20', '2026-02-20'),
(6, 1, NULL, 'Write user guide', 'todo', 'low', 4, NULL, '2026-03-01'),
(7, 2, 2, 'Create login screen', 'done', 'high', 6, '2026-03-15', '2026-03-02'),
(8, 2, 5, 'Attendance module', 'in_progress', 'high', 20, '2026-04-30', '2026-03-10'),
(9, 2, 4, 'Design report card layout', 'done', 'medium', 5, '2026-03-25', '2026-03-12'),
(10, 2, 3, 'Test attendance module', 'todo', 'medium', 8, '2026-05-10', '2026-03-15'),
(11, 2, 5, 'Fix login bug', 'done', 'high', 3, '2026-03-18', '2026-03-16'),
(12, 2, NULL, 'Parent notifications', 'todo', 'low', 10, NULL, '2026-04-01'),
(13, 3, 1, 'Employee list page', 'in_progress', 'medium', 10, '2026-05-15', '2026-04-12'),
(14, 3, 2, 'Leave request form', 'todo', 'medium', 8, '2026-05-30', '2026-04-15'),
(15, 3, 7, 'Test leave approval', 'todo', 'low', 4, '2026-06-05', '2026-04-20'),
(16, 3, 5, 'Salary slip download', 'todo', 'high', 12, '2026-06-15', '2026-04-22'),
(17, 1, 5, 'Payment gateway', 'in_progress', 'high', 14, '2026-03-30', '2026-03-05'),
(18, 2, 2, 'Timetable screen', 'todo', 'medium', 9, '2026-05-20', '2026-04-05');

select * from tasks;

-- QUERY SET 1 --
-- 1.Show the name and email of every developer. (3 rows) 
SELECT name, email FROM users WHERE role = "developer";

-- 2.Show every task that is not done, with its estimated hours, biggest first. (12 rows) 
SELECT * FROM tasks;

SELECT project_id, assigned_to, title, status, estimated_hours FROM tasks 
WHERE status != "done" 
ORDER BY estimated_hours DESC;

-- 3.Show high-priority tasks that are still in todo, with their due date. (2 rows)
SELECT project_id, assigned_to, title, priority, status, estimated_hours, due_date FROM tasks
WHERE priority = "high" AND status = "todo";

-- 4.Show tasks that have no due date. (2 rows) (using "IS NULL")
SELECT project_id, assigned_to, title, priority, status, estimated_hours, due_date FROM tasks
WHERE due_date IS NULL;

-- 5.Show the 5 most recently created tasks. (5 rows) 
SELECT project_id, assigned_to, title, priority, status, estimated_hours, due_date, created_at FROM tasks
ORDER BY created_at DESC LIMIT 5;

-- Extra Practice: projects with no client, tasks whose title contains the word "page", every different role in the users table.
SELECT * FROM projects; 

-- projects with no client.
SELECT * FROM projects 
WHERE client IS NULL;

-- tasks whose title contains the word "page". (used double % for matching the result)
-- 1: projects with no client.
SELECT * FROM projects 
WHERE client IS NULL;

-- 2: tasks whose title contains the word "page". (used double % for matching the result)
SELECT * FROM tasks;

SELECT * FROM tasks 
WHERE title like "%page%";

-- 3: every different role in the users table. (using DISTINCT).
SELECT * FROM users;

SELECT DISTINCT role FROM users;

-- <<<<<<<< Practice: operators and functions >>>>>>>>>

-- • Show each task with its cost, if one hour costs 500 rupees (18 rows).
SELECT * FROM tasks;
SELECT 	title, estimated_hours * 500 AS cost FROM tasks;

-- • Tasks with estimated hours between 5 and 10 (9 rows).
SELECT title, estimated_hours FROM tasks WHERE estimated_hours BETWEEN 5 AND 10;

-- • Tasks whose status is todo or in_progress, using IN (12 rows).
SELECT title, status FROM tasks WHERE status IN('todo', 'in_progress');

-- •Users whose name does not start with A (5 rows).
SELECT * FROM users;

SELECT name FROM users WHERE name NOT LIKE 'A%';

-- • Users who joined in 2026, using YEAR (6 rows).
SELECT name, joined_on FROM users WHERE YEAR(joined_on) = 2026;

-- • Every user's name in capitals, with the number of characters in it (7 rows).
SELECT upper(name) AS NAME, char_length(name) AS LENGTH FROM users;

-- • Every user's first name only, using SUBSTRING_INDEX (7 rows).
-- 1. using left function. 
SELECT left(name, 5) AS name FROM users;
-- 2. using substring_index.
SELECT substring_index(name, ' ', 1) AS name FROM users;

-- • Every task with its due date, showing "No due date" when it is empty, using IFNULL (18 rows).
SELECT * FROM tasks;

SELECT title, ifnull(due_date, 'No due date') AS due_date FROM tasks;

-- •Tasks due in April 2026, using YEAR and MONTH (1 row).
SELECT title, due_date FROM tasks WHERE year(due_date) = 2026 AND month(due_date) = 04;

-- • For each task, the number of days between created_at and due_date, using DATEDIFF (18 rows).
SELECT title, datediff(due_date, created_at) AS days FROM tasks ORDER BY days DESC;

-- • Every user's joining date written like "10 Jan 2026", using DATE_FORMAT (7 rows).
SELECT * FROM users;

SELECT name, date_format(joined_on, '%d %b %Y') AS joined_date FROM users;

-- <<<<<<<<< Query Set -2 >>>>>>>>>>

-- 6. Show every task with the name of its project. (18 rows)
SELECT * FROM tasks;
SELECT * FROM projects;
SELECT * FROM users;

SELECT title AS task_name, name AS Project_name FROM tasks 
JOIN projects 
ON tasks.project_id = projects.id;

-- 7. Show tasks that are in progress, with the name of the person working on them. (4 rows)
SELECT distinct title AS task_name, name, status FROM tasks 
JOIN users 
ON tasks.assigned_to = users.id
WHERE status = 'in_progress';

-- 8. Show all tasks of Shop Website with the assigned person's name, including tasks nobody is assigned to. (7 rows)

SELECT t.title, u.name AS assigned_person 
FROM tasks t
INNER JOIN projects p
	ON t.project_id = p.id
LEFT JOIN users u 
	ON t.assigned_to = u.id
WHERE p.name= 'Shop Website';

-- 9. Find the user who has no tasks at all. (1 row)
SELECT * FROM users;
SELECT * FROM tasks;

SELECT u.id, u.name, t.title FROM users u
LEFT JOIN tasks t
ON u.id = t.assigned_to
WHERE t.id IS NULL;

-- 10. Find the project that has no tasks yet. (1 row)
SELECT * FROM projects;

SELECT DISTINCT p.name AS project_name, t.title AS task FROM projects p
LEFT JOIN tasks t
ON p.id = t.project_id
WHERE t.id IS NULL;

-- >>>>>> EXTRA PRACTICE <<<<<<<<< -- 

-- • Every School App task with the project name and the person's name, in one query using all three tables (6 rows).
SELECT * FROM tasks;
SELECT * FROM users;

SELECT t.title AS tasks, p.name AS project_name, u.name AS person FROM tasks t
INNER JOIN projects p 
	ON t.project_id = p.id 
LEFT JOIN users u
	ON t.assigned_to = u.id
WHERE p.name = "School App" AND assigned_to IS NOT NULL;

-- >>>>>>> QUERY SET - 3 <<<<<<< --

-- 11. How many tasks are there in each status? (3 rows)
SELECT * FROM tasks;

SELECT status, count(*) AS total_tasks FROM tasks
GROUP BY status;

-- 12. How many tasks does each project have? Include the project with zero tasks. (4 rows)
SELECT * FROM tasks;

SELECT p.name AS project_name, count(t.id) AS total_tasks FROM projects p
LEFT JOIN tasks t
	ON p.id = t.project_id
GROUP BY p.id, p.name;

-- 13. For each person, the total estimated hours of their unfinished tasks, highest first. (5 rows) 

SELECT * FROM users;
SELECT * FROM tasks;

SELECT u.name, SUM(t.estimated_hours) AS total_hours FROM users u
INNER JOIN tasks t
	ON u.id = t.assigned_to
WHERE t.status != "Completed"
GROUP BY u.id, u.name
ORDER BY total_hours DESC;

-- 14. Which people have 3 or more tasks? (3 rows)

SELECT u.name AS person, COUNT(t.id) AS total_tasks FROM users u
INNER JOIN tasks t
	ON u.id = t.assigned_to 
GROUP BY u.id, u.name
HAVING total_tasks >= 3;

-- 15. For each project, show the number of done tasks and the total number of tasks side by side. (3 rows)

SELECT p.name AS project_name, 
	SUM(CASE 
		WHEN t.status = 'done' THEN 1
        ELSE 0
	END) AS done_tasks, COUNT(t.id) AS total_tasks FROM projects p
LEFT JOIN tasks t
	ON p.id = t.project_id
WHERE t.title IS NOT NULL
GROUP BY p.id, p.name;

-- >>>>>>> QUERY SET - 4 <<<<<< --

-- 16. Add yourself as a new user with the role developer.
SELECT * FROM users;

INSERT INTO users values 
(8, "Nij Bhavsar", "nij@gmail.com", "developer", current_date);

-- 17. Assign the task "Write user guide" to yourself and set its status to in_progress.
SELECT * FROM tasks;
INSERT INTO tasks VALUES 
(19, 4, 8, "Write user guide", "in_progress", "medium", 3, '2026-12-18', current_date);

SELECT * FROM projects;

-- 18. Mark every in-progress task of School App as done. (1 row changed)

UPDATE tasks
SET status = "done"
WHERE project_id = 2 AND status = "in_progress";

-- 19. Try to add a task with project_id 99, and a user with an email that already exists. Write down each error and which constraint stopped it.

INSERT INTO users VALUES
(9, "Jil Bhavsar", "nij@gmail.com", "tester", current_date);

/*  ERROR : 0	39	12:29:57	INSERT INTO users VALUES
 (9, "Jil Bhavsar", "nij@gmail.com", "tester", current_date)	Error Code: 1062. Duplicate entry 'nij@gmail.com' for key 'users.email'	0.016 sec, EMAIL constraint stopped it!*/

INSERT INTO tasks VALUES 
(20, 99, 9, "make a footer", "todo", "high", 5);

/* Error : 0	40	12:31:46	INSERT INTO tasks VALUES 
 (20, 99, 9, "make a footer", "todo", "high", 5)	Error Code: 1136. Column count doesn't match value count at row 1	0.000 sec, project_id stopped it! */
 
 -- 20.	Delete the task "Fix login bug" safely: SELECT first, then DELETE. Then try to delete the Shop Website project and explain why the database refuses.
 
 SELECT * FROM tasks;
 
 SELECT * FROM tasks 
 WHERE title = "Fix login bug";
 
 DELETE FROM tasks 
 WHERE id = 11;
 
 SELECT * FROM projects;
 
 DELETE FROM projects 
 WHERE id = 1;
 
 /* Error : 0	50	12:40:01	DELETE FROM projects 
  WHERE id = 1	Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails (`fresher_db`.`tasks`, CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`))	0.000 sec */
  
  -- >>>>>>> WEEK - 7 SQL <<<<<<<<< -- 
  
DROP DATABASE fresher_db;  
-- then ran the previous commands for database creation and for inserting data!

-- >>>>>> Task: slow query lab <<<<<< -- 

SET SESSION cte_max_recursion_depth = 200001;

CREATE TABLE orders_big (
  id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  status VARCHAR(20) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  created_at DATETIME NOT NULL
);

INSERT INTO orders_big (customer_id, status, amount, created_at)
WITH RECURSIVE seq (n) AS (
  SELECT 1 UNION ALL SELECT n + 1 FROM seq WHERE n < 200000
)
SELECT
  FLOOR(1 + RAND() * 5000),
  ELT(FLOOR(1 + RAND() * 3), 'pending', 'paid', 'cancelled'),
  ROUND(RAND() * 5000, 2),
  DATE_SUB('2026-12-01 00:00:00', INTERVAL FLOOR(RAND() * 525600) MINUTE)
FROM seq;

-- 1. Run SELECT * FROM orders_big WHERE customer_id = 1234; and its EXPLAIN. Note the type and rows.
SELECT * FROM orders_big WHERE customer_id = 1234; -- It has 46 rows for that customer_id.

EXPLAIN SELECT * FROM orders_big WHERE customer_id = 1234;  -- it has one row that shows the select_type SIMPLE and shows 199917 rows.

-- 2. Add an index on customer_id. Run the same query and EXPLAIN again. What changed?

CREATE INDEX cust_ind
ON orders_big(customer_id);
/* after this the index column is shown in the explain. */

-- 3. Add an index on created_at. Compare WHERE DATE(created_at) = '2026-06-15' with WHERE created_at >= '2026-06-15' AND created_at < '2026-06-16'. Which one uses the index, and why?

CREATE INDEX ind_created_at
ON orders_big(created_at);

-- FIRST QUERY
SELECT * FROM orders_big 
WHERE DATE(created_at) = '2026-06-15';

-- SECOND QUERY
SELECT * FROM orders_big 
WHERE created_at >= '2026-06-15' AND created_at < '2026-06-16';

-- FOR CHECKING WHICH ONE USES INDEX
EXPLAIN SELECT * FROM orders_big 
WHERE DATE(created_at) = '2026-06-15';

EXPLAIN SELECT * FROM orders_big 
WHERE created_at >= '2026-06-15' AND created_at < '2026-06-16';

-- ANSWER: For this the second query uses the index! Because it compares the date, that's why it uses index.

-- 4. For WHERE customer_id = 1234 AND status = 'paid', create a composite index and check EXPLAIN. Then test a query on status alone. Is the composite index used? Explain using the leftmost-column rule.

CREATE INDEX ind_cust_id_status
ON orders_big(customer_id, status);

EXPLAIN SELECT * FROM orders_big
WHERE customer_id = 1234
AND status = 'paid';

-- testing a query for status alone.
EXPLAIN SELECT * FROM orders_big 
WHERE status = 'paid';

-- testing a query for id alone.
EXPLAIN SELECT * FROM orders_big 
WHERE customer_id = 1234;

/* ANSWER: I have check this above query alone and with both, then i have seen that the left side column uses index, 
because when i create the index the first column is 'customer_id', so the sql does not use the index efficiently with the second column 'status'. */

-- >>>>>>> Practice: Window functions <<<<<<<<< -- 

-- • Number each task inside its project, oldest first, using ROW_NUMBER (18 rows).
SELECT * FROM tasks;

SELECT t.project_id, p.name, t.title,
ROW_NUMBER() OVER 
(PARTITION BY t.project_id
ORDER BY created_at ASC, t.id ASC) AS task_number, t.created_at FROM tasks t
JOIN projects p 
	ON t.project_id = p.id;

-- • The three most recent tasks of each project, in one query (9 rows).

SELECT * FROM (SELECT t.project_id, p.name, t.title,
ROW_NUMBER() OVER 
(PARTITION BY t.project_id 
ORDER BY created_at DESC) AS task_number, t.created_at FROM tasks t
JOIN projects p 
	ON t.project_id = p.id) AS ranked_task 
    WHERE task_number <= 3;

-- • Rank tasks by estimated hours inside each priority with RANK, then with DENSE_RANK. Find where the two give different numbers and explain why.

SELECT id, title, priority, estimated_hours,
RANK() OVER (
PARTITION BY priority
ORDER BY estimated_hours DESC) AS task_RANK, 
DENSE_RANK() OVER 
(PARTITION BY priority
ORDER BY estimated_hours DESC) AS dense_task_RANK FROM tasks;

-- in the above query i get two equal rank of 6 because both the value have equal estimated_hours..

-- • For each task, show the created_at of the previous task in the same project, using LAG (18 rows).
SELECT id, title, priority, estimated_hours, created_at,
LAG(created_at) OVER (
	PARTITION BY project_id
    ORDER BY created_at ASC) AS previous_task_date FROM tasks;
    
-- • A running total of estimated hours inside each project, by created date (18 rows).
 
SELECT t.id, p.name, t.project_id, t.title, t.priority, t.estimated_hours AS estimated_tasks_hour,
SUM(t.estimated_hours) OVER (
	PARTITION BY t.project_id
    ORDER BY t.created_at ASC) AS total_hours_project, t.created_at FROM tasks t
    INNER JOIN projects p
    ON t.project_id = p.id;