--Listing Employee Details

SELECT e."Emp_no", e."First_Name", e."Last_Name", e."Sex", s."salary"
FROM "Employees" e
JOIN "Salaries" s ON e."Emp_no"=s."Emp_no";

--Details for Employees Hired in 1986

SELECT "First_Name", "Last_Name", "Hire_Date" FROM "Employees"
WHERE RIGHT("Hire_Date",4)='1986';

--Manager Info for Departments

SELECT d."Dept_no", d."Dept_Name", m."Emp_no", e."First_Name", e."Last_Name" FROM "Dept_Manager" m
JOIN "Departments" d ON d."Dept_no"=m."Dept_no"
JOIN "Employees" e ON e."Emp_no"=m."Emp_no";

--Depts for Each Employee

SELECT e."Emp_no", e."First_Name", e."Last_Name", d."Dept_Name" FROM "Employees" e
JOIN "Dept_Employees" b ON b."Emp_no"=e."Emp_no"
JOIN "Departments" d on d."Dept_no"=b."Dept_no";

--Info for employees named Hercules with last name starting with B

SELECT "First_Name", "Last_Name", "Sex" FROM "Employees"
WHERE "First_Name"='Hercules' AND LEFT("Last_Name",1)='B';

--Info for employees in Sales

SELECT e."Emp_no", e."First_Name", e."Last_Name", d."Dept_Name" FROM "Employees" e
JOIN "Dept_Employees" b ON e."Emp_no"= b."Emp_no" 
JOIN "Departments" d On d."Dept_no"=b."Dept_no" 
WHERE d."Dept_Name"='Sales';

--Info for employees in Sales and Development

SELECT e."Emp_no", e."First_Name", e."Last_Name", d."Dept_Name" FROM "Employees" e
JOIN "Dept_Employees" b ON e."Emp_no"= b."Emp_no" 
JOIN "Departments" d On d."Dept_no"=b."Dept_no" 
WHERE d."Dept_Name"='Sales' OR d."Dept_Name"='Development';

--Counts of each Last Name in Descending Order

SELECT "Last_Name", COUNT("Last_Name") FROM "Employees"
GROUP BY "Last_Name"
ORDER BY "Last_Name" DESC;