-- 1.Create database and import table
CREATE DATABASE Health

USE Health;

-- 2.View table
Select *
From Healthcare;

-- 3.change date format to MM/DD/YYYY

Select Date_of_Admission, Convert(Varchar(10), Date_of_Admission, 110) As Admitted,
	Discharge_Date, Convert(Varchar(10), Discharge_Date, 110) As Admitted
From Healthcare;

--- Added 2 new columns
Alter Table Healthcare
Add Admission_Date Varchar(10), 
	Discharged_Date Varchar(10);

--- Set newly created columns into formatted date
Update Healthcare
Set Admission_Date = Convert(Varchar(10), Date_of_Admission, 110),
	Discharged_Date = Convert(Varchar(10), Discharge_Date, 110);

--- Delete the 2 Old Date Columns LATER

-- 4. Modify name casing
Exec sp_rename
    'Healthcare.Name',
    'Patient_Name',
    'COLUMN';
	-- Rename column 'Name' to 'Patient_Name'

Select Patient_Name
From Healthcare;

SELECT
    Patient_Name,
	UPPER(LEFT(Patient_Name, 1)) +
    LOWER(SUBSTRING(Patient_Name, 2, CHARINDEX(' ', Patient_Name) - 1)) +
    UPPER(SUBSTRING(Patient_Name, CHARINDEX(' ', Patient_Name) + 1, 1)) +
    LOWER(SUBSTRING(Patient_Name, CHARINDEX(' ', Patient_Name) + 2, LEN(Patient_Name))) AS Patient_Name,
    Age
FROM Healthcare;

--- Honorifics exist in patient name and gender not properly matched. All patient name with Mr. and Mrs. should be 'Male' and 'Female' respectively
--- Filter patient name with mr. and convert all female into male.
Select Patient_Name,
	Gender
From Healthcare
Where Patient_Name Like 'Mr.%';

--- Group count by gender
Select Gender,
	Count(Patient_Name)
From Healthcare
Where Patient_Name Like 'Mr.%'
Group by Gender;

Update Healthcare
Set Gender = 'Male'
Where Patient_Name Like 'Mr.%';

--- Filter patient name with mrs. and convert all male into female.
Select Patient_Name,
	Gender
From Healthcare
Where Patient_Name Like 'Mrs.%';

--- Group count by gender
Select Gender,
	Count(Patient_Name)
From Healthcare
Group by Gender;

Update Healthcare
Set Gender = 'Female'
Where Patient_Name Like 'Mrs.%';

--- Filter patient name with ms. and convert all male into female.
Select Patient_Name,
	Gender
From Healthcare
Where Patient_Name Like 'Ms.%';

Update Healthcare
Set Gender = 'Female'
Where Patient_Name Like 'Ms.%';

--- Verify the values
Select Patient_Name, 
		Gender
From Healthcare;

--- Removing honorifics (Mr., Mrs., Ms., Dr.)
SELECT
    CASE
        WHEN LOWER(Patient_Name) LIKE 'Mrs. %'
            THEN LTRIM(SUBSTRING(Patient_Name, 6, LEN(Patient_Name)))
        WHEN LOWER(Patient_Name) LIKE 'Mr. %'
            THEN LTRIM(SUBSTRING(Patient_Name, 5, LEN(Patient_Name)))
		WHEN LOWER(Patient_Name) LIKE 'Ms. %'
            THEN LTRIM(SUBSTRING(Patient_Name, 5, LEN(Patient_Name)))
		WHEN LOWER(Patient_Name) LIKE 'Dr. %'
            THEN LTRIM(SUBSTRING(Patient_Name, 5, LEN(Patient_Name)))
        ELSE Patient_Name
    END AS Patient_Name,
    Gender
FROM Healthcare;

Update Healthcare
Set Patient_Name =
	CASE
        WHEN LOWER(Patient_Name) LIKE 'Mrs. %'
            THEN LTRIM(SUBSTRING(Patient_Name, 6, LEN(Patient_Name)))
        WHEN LOWER(Patient_Name) LIKE 'Mr. %'
            THEN LTRIM(SUBSTRING(Patient_Name, 5, LEN(Patient_Name)))
		WHEN LOWER(Patient_Name) LIKE 'Ms. %'
            THEN LTRIM(SUBSTRING(Patient_Name, 5, LEN(Patient_Name)))
		WHEN LOWER(Patient_Name) LIKE 'Dr. %'
            THEN LTRIM(SUBSTRING(Patient_Name, 5, LEN(Patient_Name)))
        ELSE Patient_Name
    END;

--- Transforming patient name cases.
--- View Column
Select Patient_Name, 
		Gender
From Healthcare;

--- Updating column values
WITH ProperCase AS (
    SELECT
        Patient_Name,
        0 AS Position,
        CAST('' AS NVARCHAR(MAX)) AS FormattedName
    FROM Healthcare
    WHERE Patient_Name IS NOT NULL

    UNION ALL

    SELECT
        Patient_Name,
        Position + 1,
        FormattedName +
        CASE
            WHEN Position = 0
                 OR SUBSTRING(Patient_Name, Position, 1) = ' '
            THEN UPPER(SUBSTRING(Patient_Name, Position + 1, 1))
            ELSE LOWER(SUBSTRING(Patient_Name, Position + 1, 1))
        END
    FROM ProperCase
    WHERE Position < LEN(Patient_Name)
)
UPDATE i
SET i.Patient_Name = p.FormattedName
FROM Healthcare AS i
INNER JOIN ProperCase AS p
    ON i.Patient_Name = p.Patient_Name
WHERE p.Position = LEN(p.Patient_Name)
OPTION (MAXRECURSION 0);

-- 5. Removing rows with Phd, Dds and MD for Patient Name and Doctor columns
Delete From Healthcare
Where Patient_Name Like '%Phd%';

Delete From Healthcare
Where Patient_Name Like '%Dds%';

Delete From Healthcare
Where Patient_Name Like '%MD%';

Delete From Healthcare
Where Doctor Like '%Phd%';

Delete From Healthcare
Where Doctor Like '%Dds%';

Delete From Healthcare
Where Doctor Like '%MD%';

-- 6. Removing duplicates
--- Removing duplicates
With HealthCTE As (
	Select *, ROW_NUMBER()
          Over (Partition by
		  Patient_Name
	Order by Patient_Name) AS Row_Num
FROM Healthcare)

Delete From HealthCTE
Where Row_Num > 1;

-- 6. Delete columns and transforming column formats
Alter Table Healthcare
Drop Column Date_of_Admission, Discharge_Date;

Alter Table Healthcare
Alter Column Billing_Amount Decimal(10, 2);

--- Final checking and verification
Select *
From Healthcare
Order by Patient_Name;