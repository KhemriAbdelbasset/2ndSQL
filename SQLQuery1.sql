create table employee (
		Num_E int primary key,
		Name varchar (255),
		position varchar (255),
		salary decimal (10,2),

		)

create table department (
		Num_S int primary key,
		label varchar(255),
		manager_name varchar(255),
		)

create table project (
		num_p int primary key,
		title varchar(255),
		startDate date,
		endDate date, 
		)


create table employee_project (
    Employee_num_e INT,
    Project_num_p INT,
    Role VARCHAR(255),
    PRIMARY KEY (Employee_Num_E, Project_Num_P), -- composite key
    FOREIGN KEY (Employee_Num_E) REFERENCES Employee(Num_E),
    FOREIGN KEY (Project_Num_P) REFERENCES Project(Num_P)
);





alter table employee add department_num_s int;

ALTER TABLE Employee
ADD CONSTRAINT fk_employee_department
FOREIGN KEY (Department_Num_S)
REFERENCES Department(Num_S);

ALTER TABLE Project ADD Department_Num_S INT;

ALTER TABLE Project
ADD CONSTRAINT fk_project_department
FOREIGN KEY (Department_Num_S)
REFERENCES Department(Num_S);




insert into department (Num_S, label, manager_name ) 
values ( 1, 'IT', 'Alice Johnson'),
	   (2, 'HR', 'Bob Smith'),
	   (3, 'Marketing', 'Clara Benett');


insert into employee ( Num_E, Name, position, salary, department_num_S)
values (101, 'John Doe', 'Developer', 60000.00, 1),
( 102, 'Jane Smith','Analyst', 55000.00, 2),
(103,'Mike Brown', 'Designer', 50000.00, 3),
(104, 'Sarah Johnson', 'Data Scientist', 70000.00, 1),
( 105, 'Emma Wilson', 'HR Specialist',52000.00,  2);

insert into project (num_p, title, startDate,endDate, department_num_s )
values ( 201, 'Website Redesign', '2024-01-15', '2024-06-30', 1),
( 202, 'Employee Onboarding', '2024-03-01', '2024-09-01', 2),
( 203, 'Market Research', '2024-02-01', '2024-07-31',3),
(204, 'IT Infrastructure Setup', '2024-04-01', '2024-12-31',1);


insert into employee_project (Employee_num_e, Project_num_p,Role)
values ( 101, 201, 'Frontend Developer'),
(104, 201,  'Backend Developer'),
(102, 202, 'rainer'),
(105, 202, 'Coordinator'),
(103, 203, 'Research Lead'),
(101, 204,'Network Specialist');


update employee_project set Role = 'Full Stack Developer' where Employee_num_e = 101;


delete from employee_project where Employee_num_e= 103;
delete from employee where Num_E = 103;