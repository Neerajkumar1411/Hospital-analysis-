DROP TABLE IF EXISTS hospital;
CREATE TABLE hospital(	
	Hospital_Name VARCHAR (100),
	Location VARCHAR (100),
	Department VARCHAR (100),
	Doctors_Count INT,
	Patients_Count INT,
	Admission_Date DATE,
	Discharge_Date DATE,
	Medical_Expenses NUMERIC (10,2)
);

SELECT * FROM hospital;

--Total number of patients:

SELECT sum (Patients_Count) as TOTAL_PATIENTS 
FROM hospital;

--Average number of doctors per hispital:

SELECT  Hospital_Name, Avg(Doctors_Count) as Avg_doctors_per_hospital
FROM hospital
GROUP BY HOSPITAL_NAME;

--Top 3 Departments with the Highest Number of Patients:

SELECT department , Patients_Count
FROM hospital
ORDER BY Patients_Count DESC LIMIT 3;

--Hospital with the Maximum Medical Expenses :

SELECT Hospital_Name , MAX(Medical_Expenses) AS max_medical_expense
FROM hospital
GROUP BY hospital_name,hospital.medical_expenses
ORDER BY Medical_Expenses DESC ;

--Calculate the average medical expenses per day for each hospital:


SELECT Admission_Date,Discharge_Date,Medical_Expenses,
		(Discharge_Date-Admission_Date ) AS TOTAL_DAYS,
		Medical_Expenses / (Discharge_Date-Admission_Date)  AS T_EXPENSE_DAY
		FROM hospital;

/* Find the patient with the longest stay by calculating the difference between 
   Discharge Date and Admission Date.*/

SELECT Admission_Date,Discharge_Date,
(Discharge_Date-Admission_Date ) AS TOTAL_DAYS
FROM hospital
ORDER BY TOTAL_DAYS DESC ;


--Count the total number of patients treated in each city:

SELECT LOCATION AS CITY,
  SUM(patients_count) AS Total_patients
FROM hospital
GROUP BY LOCATION
ORDER BY TOTAL_PATIENTS DESC;

--Calculate the average number of days patients spend in each department. 

SELECT Department,
avg(Discharge_Date-Admission_Date ) AS Avg_Days_Spent
FROM Hospital
GROUP BY Department
ORDER BY Avg_Days_Spent DESC;

--Find the department with the least number of patients:

SELECT department, 
min(patients_count) as min_patients
FROM hospital
group by department
order by min_patients ;

--Group the data by month and calculate the total medical expenses for each month. 


SELECT
  to_char(date_trunc('month', admission_date), 'YYYY-MM') AS month,
  SUM(medical_expenses) AS total_medical_expenses
FROM hospital
GROUP BY 1
ORDER BY 1;



