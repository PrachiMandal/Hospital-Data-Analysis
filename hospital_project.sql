CREATE TABLE hospital(Hospital_Name VARCHAR(100),
					  Location VARCHAR(100),
					  Department VARCHAR(100),
					  Doctors_Count INT,
					  Patients_Count INT,
					  Admission_Date DATE,
					  Discharge_Date DATE,
					  Medical_Expenses NUMERIC(10,2)
);
SELECT * FROM hospital;

--1. Write an SQL query to find the total number of patients across all hospitals.
SELECT SUM(patients_count) AS total_patients FROM hospital;

--2. Retrieve the average count of doctors available in each hospital.
SELECT hospital_name, AVG(doctors_count) AS avg_doctors
FROM hospital
GROUP BY hospital_name;


--3. Find the top 3 hospital departments that have the highest number of patients.
SELECT department, SUM(patients_count) AS total_patients
FROM hospital
GROUP BY department
ORDER BY total_patients DESC LIMIT 3;

--4. Identify the hospital that recorded the highest medical expenses.
SELECT  hospital_name, SUM(medical_expenses) AS total_expenses
FROM hospital
GROUP BY hospital_name
ORDER BY total_expenses DESC LIMIT 1;



--5. Calculate the average medical expenses per day for each hospital.
SELECT hospital_name, AVG(medical_expenses) AS avg_expenses
FROM hospital
GROUP BY hospital_name;




/*6. Find the patient with the longest stay by calculating the difference between
Discharge Date and Admission Date.*/
SELECT hospital_name, location, department,
		patients_count, admission_date, discharge_date,
		(discharge_date- admission_date) AS days_stayed
FROM hospital
ORDER BY days_stayed DESC;



--7. Count the total number of patients treated in each city.
SELECT location, SUM(patients_count) AS total_patients
FROM hospital
GROUP BY location;

--8. Calculate the average number of days patients spend in each department.
SELECT department, AVG(discharge_date- admission_date) AS avg_stay
FROM hospital
GROUP BY department;


--9. Find the department with the least number of patients.
SELECT department, SUM(patients_count) AS total_patients
FROM hospital
GROUP BY department
ORDER BY total_patients LIMIT 1;


--10. Group the data by month and calculate the total medical expenses for each month.
SELECT 
		TO_CHAR(admission_date, 'YYYY-MM') AS month,
		SUM(medical_expenses) AS monthly_expenses
FROM hospital
GROUP BY month
ORDER BY month;








