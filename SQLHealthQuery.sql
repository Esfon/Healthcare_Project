-- 1.Create database and import table
CREATE DATABASE Health

USE Health;

-- 2.View table
Select *
From Healthcare;

-- 3.Change date format to MM/DD/YYYY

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

-- 4. Modify column values
Exec sp_rename
    'Healthcare.Name',
    'Patient_Name',
    'Column';
	-- Rename column 'Name' to 'Patient_Name'

Select Patient_Name
From Healthcare;

Select
    Patient_Name,
	Upper(LEFT(Patient_Name, 1)) +
    Lower(Substring(Patient_Name, 2, Charindex(' ', Patient_Name) - 1)) +
    Upper(Substring(Patient_Name, Charindex(' ', Patient_Name) + 1, 1)) +
    Lower(Substring(Patient_Name, Charindex(' ', Patient_Name) + 2, Len(Patient_Name))) AS Patient_Name,
    Age
From Healthcare;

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
Select
    Case
        When Lower(Patient_Name) LIKE 'Mrs. %'
            Then LTrim(Substring(Patient_Name, 6, Len(Patient_Name)))
        When Lower(Patient_Name) LIKE 'Mr. %'
            Then LTrim(Substring(Patient_Name, 5, Len(Patient_Name)))
		When Lower(Patient_Name) LIKE 'Ms. %'
            Then LTrim(Substring(Patient_Name, 5, Len(Patient_Name)))
		When Lower(Patient_Name) LIKE 'Dr. %'
            Then LTrim(Substring(Patient_Name, 5, Len(Patient_Name)))
        Else Patient_Name
    End As Patient_Name,
    Gender
From Healthcare;

Update Healthcare
Set Patient_Name =
	Case
        When Lower(Patient_Name) LIKE 'Mrs. %'
            Then LTrim(Substring(Patient_Name, 6, Len(Patient_Name)))
        When Lower(Patient_Name) LIKE 'Mr. %'
            Then LTrim(Substring(Patient_Name, 5, Len(Patient_Name)))
		When Lower(Patient_Name) LIKE 'Ms. %'
            Then LTrim(Substring(Patient_Name, 5, Len(Patient_Name)))
		When Lower(Patient_Name) LIKE 'Dr. %'
            Then LTrim(Substring(Patient_Name, 5, Len(Patient_Name)))
        Else Patient_Name
    End;

--- Transforming patient name cases.
--- View Column
Select Patient_Name, 
		Gender
From Healthcare;

--- Updating column values
With ProperCase As (
    Select
        Patient_Name,
        0 As Position,
        Cast('' As Nvarchar(MAX)) As FormattedName
    From Healthcare
    Where Patient_Name Is Not Null

    Union All

    Select
        Patient_Name,
        Position + 1,
        FormattedName +
        Case
            When Position = 0
                 Or Substring(Patient_Name, Position, 1) = ' '
            Then Upper(Substring(Patient_Name, Position + 1, 1))
            Else Lower(Substring(Patient_Name, Position + 1, 1))
        End
    From ProperCase
    Where Position < Len(Patient_Name)
)
Update i
Set i.Patient_Name = p.FormattedName
From Healthcare As i
Inner Join ProperCase As p
    On i.Patient_Name = p.Patient_Name
Where p.Position = Len(p.Patient_Name)
Option (MAXRECURSION 0);

--- Removing rows with Phd, Dds and MD for Patient Name and Doctor columns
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

-- Hospital column with rearranged values
Select Hospital, 
		Count(Hospital) As Number
From Healthcare
Group by Hospital
Order by Number;

-- Update hospital values
Update Healthcare
Set Hospital = 'Acevedo Ltd'
Where Hospital = 'Ltd Acevedo';

Update Healthcare
Set Hospital = 'Acosta Ltd'
Where Hospital = 'Ltd Acosta';

Update Healthcare
Set Hospital = 'Adams Ltd'
Where Hospital = 'Ltd Adams';

Update Healthcare
Set Hospital = 'Aguilar Ltd'
Where Hospital = 'Ltd Aguilar';

Update Healthcare
Set Hospital = 'Alexander Ltd'
Where Hospital = 'Ltd Alexander';

Update Healthcare
Set Hospital = 'Allen Ltd'
Where Hospital = 'Ltd Allen';

Update Healthcare
Set Hospital = 'Alvarez Ltd'
Where Hospital = 'Ltd Alvarez';

Update Healthcare
Set Hospital = 'Anderson Ltd'
Where Hospital = 'Ltd Anderson';

Update Healthcare
Set Hospital = 'Andrade Ltd'
Where Hospital = 'Ltd Andrade';

Update Healthcare
Set Hospital = 'Arellano Ltd'
Where Hospital = 'Ltd Arellano';

Update Healthcare
Set Hospital = 'Arnold Ltd'
Where Hospital = 'Ltd Arnold';

Update Healthcare
Set Hospital = 'Arroyo Ltd'
Where Hospital = 'Ltd Arroyo';

Update Healthcare
Set Hospital = 'Atkins Ltd'
Where Hospital = 'Ltd Atkins';

Update Healthcare
Set Hospital = 'Austin Ltd'
Where Hospital = 'Ltd Austin';

Update Healthcare
Set Hospital = 'Avila Ltd'
Where Hospital = 'Ltd Avila';

Update Healthcare
Set Hospital = 'Ayers Ltd'
Where Hospital = 'Ltd Ayers';

Update Healthcare
Set Hospital = 'Bailey Ltd'
Where Hospital = 'Ltd Bailey';

Update Healthcare
Set Hospital = 'Baird Ltd'
Where Hospital = 'Ltd Baird';

Update Healthcare
Set Hospital = 'Baker Ltd'
Where Hospital = 'Ltd Baker';

Update Healthcare
Set Hospital = 'Baldwin Ltd'
Where Hospital = 'Ltd Baldwin';

Update Healthcare
Set Hospital = 'Barber Ltd'
Where Hospital = 'Ltd Barber';

Update Healthcare
Set Hospital = 'Barker Ltd'
Where Hospital = 'Ltd Barker';

Update Healthcare
Set Hospital = 'Barnes Ltd'
Where Hospital = 'Ltd Barnes';

Update Healthcare
Set Hospital = 'Barrett Ltd'
Where Hospital = 'Ltd Barrett';

Update Healthcare
Set Hospital = 'Bartlett Ltd'
Where Hospital = 'Ltd Bartlett';

Update Healthcare
Set Hospital = 'Beard Ltd'
Where Hospital = 'Ltd Beard';

Update Healthcare
Set Hospital = 'Beasley Ltd'
Where Hospital = 'Ltd Beasley';

Update Healthcare
Set Hospital = 'Beck Ltd'
Where Hospital = 'Ltd Beck';

Update Healthcare
Set Hospital = 'Bell Ltd'
Where Hospital = 'Ltd Bell';

Update Healthcare
Set Hospital = 'Bender Ltd'
Where Hospital = 'Ltd Bender';

Update Healthcare
Set Hospital = 'Benitez Ltd'
Where Hospital = 'Ltd Benitez';

Update Healthcare
Set Hospital = 'Bennett Ltd'
Where Hospital = 'Ltd Bennett';

Update Healthcare
Set Hospital = 'Benson Ltd'
Where Hospital = 'Ltd Benson';

Update Healthcare
Set Hospital = 'Berger Ltd'
Where Hospital = 'Ltd Berger';

Update Healthcare
Set Hospital = 'Best Ltd'
Where Hospital = 'Ltd Best';

Update Healthcare
Set Hospital = 'Black Ltd'
Where Hospital = 'Ltd Black';

Update Healthcare
Set Hospital = 'Blevins Ltd'
Where Hospital = 'Ltd Blevins';

Update Healthcare
Set Hospital = 'Bonilla Ltd'
Where Hospital = 'Ltd Bonilla';

Update Healthcare
Set Hospital = 'Boone Ltd'
Where Hospital = 'Ltd Boone';

Update Healthcare
Set Hospital = 'Boyer Ltd'
Where Hospital = 'Ltd Boyer';

Update Healthcare
Set Hospital = 'Bradley Ltd'
Where Hospital = 'Ltd Bradley';

Update Healthcare
Set Hospital = 'Bradshaw Ltd'
Where Hospital = 'Ltd Bradshaw';

Update Healthcare
Set Hospital = 'Braun Ltd'
Where Hospital = 'Ltd Braun';

Update Healthcare
Set Hospital = 'Briggs Ltd'
Where Hospital = 'Ltd Briggs';

Update Healthcare
Set Hospital = 'Brock Ltd'
Where Hospital = 'Ltd Brock';

Update Healthcare
Set Hospital = 'Brooks Ltd'
Where Hospital = 'Ltd Brooks';

Update Healthcare
Set Hospital = 'Brown Ltd'
Where Hospital = 'Ltd Brown';

Update Healthcare
Set Hospital = 'Bryant Ltd'
Where Hospital = 'Ltd Bryant';

Update Healthcare
Set Hospital = 'Buchanan Ltd'
Where Hospital = 'Ltd Buchanan';

Update Healthcare
Set Hospital = 'Buck Ltd'
Where Hospital = 'Ltd Buck';

Update Healthcare
Set Hospital = 'Bullock Ltd'
Where Hospital = 'Ltd Bullock';

Update Healthcare
Set Hospital = 'Burke Ltd'
Where Hospital = 'Ltd Burke';

Update Healthcare
Set Hospital = 'Burns Ltd'
Where Hospital = 'Ltd Burns';

Update Healthcare
Set Hospital = 'Burton Ltd'
Where Hospital = 'Ltd Burton';

Update Healthcare
Set Hospital = 'Butler Ltd'
Where Hospital = 'Ltd Butler';

Update Healthcare
Set Hospital = 'Byrd Ltd'
Where Hospital = 'Ltd Byrd';

Update Healthcare
Set Hospital = 'Caldwell Ltd'
Where Hospital = 'Ltd Caldwell';

Update Healthcare
Set Hospital = 'Calhoun Ltd'
Where Hospital = 'Ltd Calhoun';

Update Healthcare
Set Hospital = 'Callahan Ltd'
Where Hospital = 'Ltd Callahan';

Update Healthcare
Set Hospital = 'Cameron Ltd'
Where Hospital = 'Ltd Cameron';

Update Healthcare
Set Hospital = 'Campbell Ltd'
Where Hospital = 'Ltd Campbell';

Update Healthcare
Set Hospital = 'Campos Ltd'
Where Hospital = 'Ltd Campos';

Update Healthcare
Set Hospital = 'Cantu Ltd'
Where Hospital = 'Ltd Cantu';

Update Healthcare
Set Hospital = 'Cardenas Ltd'
Where Hospital = 'Ltd Cardenas';

Update Healthcare
Set Hospital = 'Carrillo Ltd'
Where Hospital = 'Ltd Carrillo';

Update Healthcare
Set Hospital = 'Carson Ltd'
Where Hospital = 'Ltd Carson';

Update Healthcare
Set Hospital = 'Carter Ltd'
Where Hospital = 'Ltd Carter';

Update Healthcare
Set Hospital = 'Castillo Ltd'
Where Hospital = 'Ltd Castillo';

Update Healthcare
Set Hospital = 'Castro Ltd'
Where Hospital = 'Ltd Castro';

Update Healthcare
Set Hospital = 'Cervantes Ltd'
Where Hospital = 'Ltd Cervantes';

Update Healthcare
Set Hospital = 'Chambers Ltd'
Where Hospital = 'Ltd Chambers';

Update Healthcare
Set Hospital = 'Chan Ltd'
Where Hospital = 'Ltd Chan';

Update Healthcare
Set Hospital = 'Chavez Ltd'
Where Hospital = 'Ltd Chavez';

Update Healthcare
Set Hospital = 'Cherry Ltd'
Where Hospital = 'Ltd Cherry';

Update Healthcare
Set Hospital = 'Christensen Ltd'
Where Hospital = 'Ltd Christensen';

Update Healthcare
Set Hospital = 'Chung Ltd'
Where Hospital = 'Ltd Chung';

Update Healthcare
Set Hospital = 'Clark Ltd'
Where Hospital = 'Ltd Clark';

Update Healthcare
Set Hospital = 'Cline Ltd'
Where Hospital = 'Ltd Cline';

Update Healthcare
Set Hospital = 'Cobb Ltd'
Where Hospital = 'Ltd Cobb';

Update Healthcare
Set Hospital = 'Cochran Ltd'
Where Hospital = 'Ltd Cochran';

Update Healthcare
Set Hospital = 'Coffey Ltd'
Where Hospital = 'Ltd Coffey';

Update Healthcare
Set Hospital = 'Cohen Ltd'
Where Hospital = 'Ltd Cohen';

Update Healthcare
Set Hospital = 'Collins Ltd'
Where Hospital = 'Ltd Collins';

Update Healthcare
Set Hospital = 'Conner Ltd'
Where Hospital = 'Ltd Conner';

Update Healthcare
Set Hospital = 'Conrad Ltd'
Where Hospital = 'Ltd Conrad';

Update Healthcare
Set Hospital = 'Contreras Ltd'
Where Hospital = 'Ltd Contreras';

Update Healthcare
Set Hospital = 'Conway Ltd'
Where Hospital = 'Ltd Conway';

Update Healthcare
Set Hospital = 'Cook Ltd'
Where Hospital = 'Ltd Cook';

Update Healthcare
Set Hospital = 'Cooper Ltd'
Where Hospital = 'Ltd Cooper';

Update Healthcare
Set Hospital = 'Cortez Ltd'
Where Hospital = 'Ltd Cortez';

Update Healthcare
Set Hospital = 'Cox Ltd'
Where Hospital = 'Ltd Cox';

Update Healthcare
Set Hospital = 'Craig Ltd'
Where Hospital = 'Ltd Craig';

Update Healthcare
Set Hospital = 'Crawford Ltd'
Where Hospital = 'Ltd Crawford';

Update Healthcare
Set Hospital = 'Cross Ltd'
Where Hospital = 'Ltd Cross';

Update Healthcare
Set Hospital = 'Cruz Ltd'
Where Hospital = 'Ltd Cruz';

Update Healthcare
Set Hospital = 'Cunningham Ltd'
Where Hospital = 'Ltd Cunningham';

Update Healthcare
Set Hospital = 'Curry Ltd'
Where Hospital = 'Ltd Curry';

Update Healthcare
Set Hospital = 'Curtis Ltd'
Where Hospital = 'Ltd Curtis';

Update Healthcare
Set Hospital = 'Daniel Ltd'
Where Hospital = 'Ltd Daniel';

Update Healthcare
Set Hospital = 'Daniels Ltd'
Where Hospital = 'Ltd Daniels';

Update Healthcare
Set Hospital = 'Daugherty Ltd'
Where Hospital = 'Ltd Daugherty';

Update Healthcare
Set Hospital = 'Davidson Ltd'
Where Hospital = 'Ltd Davidson';

Update Healthcare
Set Hospital = 'Davila Ltd'
Where Hospital = 'Ltd Davila';

Update Healthcare
Set Hospital = 'Davis Ltd'
Where Hospital = 'Ltd Davis';

Update Healthcare
Set Hospital = 'Day Ltd'
Where Hospital = 'Ltd Day';

Update Healthcare
Set Hospital = 'Dean Ltd'
Where Hospital = 'Ltd Dean';

Update Healthcare
Set Hospital = 'Delacruz Ltd'
Where Hospital = 'Ltd Delacruz';

Update Healthcare
Set Hospital = 'Delgado Ltd'
Where Hospital = 'Ltd Delgado';

Update Healthcare
Set Hospital = 'Diaz Ltd'
Where Hospital = 'Ltd Diaz';

Update Healthcare
Set Hospital = 'Dickerson Ltd'
Where Hospital = 'Ltd Dickerson';

Update Healthcare
Set Hospital = 'Dillon Ltd'
Where Hospital = 'Ltd Dillon';

Update Healthcare
Set Hospital = 'Dixon Ltd'
Where Hospital = 'Ltd Dixon';

Update Healthcare
Set Hospital = 'Donaldson Ltd'
Where Hospital = 'Ltd Donaldson';

Update Healthcare
Set Hospital = 'Dougherty Ltd'
Where Hospital = 'Ltd Dougherty';

Update Healthcare
Set Hospital = 'Douglas Ltd'
Where Hospital = 'Ltd Douglas';

Update Healthcare
Set Hospital = 'Doyle Ltd'
Where Hospital = 'Ltd Doyle';

Update Healthcare
Set Hospital = 'Drake Ltd'
Where Hospital = 'Ltd Drake';

Update Healthcare
Set Hospital = 'Duncan Ltd'
Where Hospital = 'Ltd Duncan';

Update Healthcare
Set Hospital = 'Edwards Ltd'
Where Hospital = 'Ltd Edwards';

Update Healthcare
Set Hospital = 'Elliott Ltd'
Where Hospital = 'Ltd Elliott';

Update Healthcare
Set Hospital = 'Erickson Ltd'
Where Hospital = 'Ltd Erickson';

Update Healthcare
Set Hospital = 'Escobar Ltd'
Where Hospital = 'Ltd Escobar';

Update Healthcare
Set Hospital = 'Estes Ltd'
Where Hospital = 'Ltd Estes';

Update Healthcare
Set Hospital = 'Estrada Ltd'
Where Hospital = 'Ltd Estrada';

Update Healthcare
Set Hospital = 'Evans Ltd'
Where Hospital = 'Ltd Evans';

Update Healthcare
Set Hospital = 'Ferguson Ltd'
Where Hospital = 'Ltd Ferguson';

Update Healthcare
Set Hospital = 'Fernandez Ltd'
Where Hospital = 'Ltd Fernandez';

Update Healthcare
Set Hospital = 'Figueroa Ltd'
Where Hospital = 'Ltd Figueroa';

Update Healthcare
Set Hospital = 'Finley Ltd'
Where Hospital = 'Ltd Finley';

Update Healthcare
Set Hospital = 'Fisher Ltd'
Where Hospital = 'Ltd Fisher';

Update Healthcare
Set Hospital = 'Fleming Ltd'
Where Hospital = 'Ltd Fleming';

Update Healthcare
Set Hospital = 'Fletcher Ltd'
Where Hospital = 'Ltd Fletcher';

Update Healthcare
Set Hospital = 'Flores Ltd'
Where Hospital = 'Ltd Flores';

Update Healthcare
Set Hospital = 'Floyd Ltd'
Where Hospital = 'Ltd Floyd';

Update Healthcare
Set Hospital = 'Foley Ltd'
Where Hospital = 'Ltd Foley';

Update Healthcare
Set Hospital = 'Ford Ltd'
Where Hospital = 'Ltd Ford';

Update Healthcare
Set Hospital = 'Foster Ltd'
Where Hospital = 'Ltd Foster';

Update Healthcare
Set Hospital = 'Fox Ltd'
Where Hospital = 'Ltd Fox';

Update Healthcare
Set Hospital = 'Francis Ltd'
Where Hospital = 'Ltd Francis';

Update Healthcare
Set Hospital = 'Franklin Ltd'
Where Hospital = 'Ltd Franklin';

Update Healthcare
Set Hospital = 'Freeman Ltd'
Where Hospital = 'Ltd Freeman';

Update Healthcare
Set Hospital = 'French Ltd'
Where Hospital = 'Ltd French';

Update Healthcare
Set Hospital = 'Friedman Ltd'
Where Hospital = 'Ltd Friedman';

Update Healthcare
Set Hospital = 'Gaines Ltd'
Where Hospital = 'Ltd Gaines';

Update Healthcare
Set Hospital = 'Gallagher Ltd'
Where Hospital = 'Ltd Gallagher';

Update Healthcare
Set Hospital = 'Gamble Ltd'
Where Hospital = 'Ltd Gamble';

Update Healthcare
Set Hospital = 'Garcia Ltd'
Where Hospital = 'Ltd Garcia';

Update Healthcare
Set Hospital = 'Garner Ltd'
Where Hospital = 'Ltd Garner';

Update Healthcare
Set Hospital = 'Garrett Ltd'
Where Hospital = 'Ltd Garrett';

Update Healthcare
Set Hospital = 'Garza Ltd'
Where Hospital = 'Ltd Garza';

Update Healthcare
Set Hospital = 'Gates Ltd'
Where Hospital = 'Ltd Gates';

Update Healthcare
Set Hospital = 'George Ltd'
Where Hospital = 'Ltd George';

Update Healthcare
Set Hospital = 'Gibson Ltd'
Where Hospital = 'Ltd Gibson';

Update Healthcare
Set Hospital = 'Gilbert Ltd'
Where Hospital = 'Ltd Gilbert';

Update Healthcare
Set Hospital = 'Gill Ltd'
Where Hospital = 'Ltd Gill';

Update Healthcare
Set Hospital = 'Golden Ltd'
Where Hospital = 'Ltd Golden';

Update Healthcare
Set Hospital = 'Gomez Ltd'
Where Hospital = 'Ltd Gomez';

Update Healthcare
Set Hospital = 'Gonzales Ltd'
Where Hospital = 'Ltd Gonzales';

Update Healthcare
Set Hospital = 'Gonzalez Ltd'
Where Hospital = 'Ltd Gonzalez';

Update Healthcare
Set Hospital = 'Goodman Ltd'
Where Hospital = 'Ltd Goodman';

Update Healthcare
Set Hospital = 'Gordon Ltd'
Where Hospital = 'Ltd Gordon';

Update Healthcare
Set Hospital = 'Graham Ltd'
Where Hospital = 'Ltd Graham';

Update Healthcare
Set Hospital = 'Grant Ltd'
Where Hospital = 'Ltd Grant';

Update Healthcare
Set Hospital = 'Gray Ltd'
Where Hospital = 'Ltd Gray';

Update Healthcare
Set Hospital = 'Green Ltd'
Where Hospital = 'Ltd Green';

Update Healthcare
Set Hospital = 'Greene Ltd'
Where Hospital = 'Ltd Greene';

Update Healthcare
Set Hospital = 'Gregory Ltd'
Where Hospital = 'Ltd Gregory';

Update Healthcare
Set Hospital = 'Griffin Ltd'
Where Hospital = 'Ltd Griffin';

Update Healthcare
Set Hospital = 'Griffith Ltd'
Where Hospital = 'Ltd Griffith';

Update Healthcare
Set Hospital = 'Grimes Ltd'
Where Hospital = 'Ltd Grimes';

Update Healthcare
Set Hospital = 'Guerra Ltd'
Where Hospital = 'Ltd Guerra';

Update Healthcare
Set Hospital = 'Guerrero Ltd'
Where Hospital = 'Ltd Guerrero';

Update Healthcare
Set Hospital = 'Gutierrez Ltd'
Where Hospital = 'Ltd Gutierrez';

Update Healthcare
Set Hospital = 'Guzman Ltd'
Where Hospital = 'Ltd Guzman';

Update Healthcare
Set Hospital = 'Hahn Ltd'
Where Hospital = 'Ltd Hahn';

Update Healthcare
Set Hospital = 'Hale Ltd'
Where Hospital = 'Ltd Hale';

Update Healthcare
Set Hospital = 'Hall Ltd'
Where Hospital = 'Ltd Hall';

Update Healthcare
Set Hospital = 'Hamilton Ltd'
Where Hospital = 'Ltd Hamilton';

Update Healthcare
Set Hospital = 'Hammond Ltd'
Where Hospital = 'Ltd Hammond';

Update Healthcare
Set Hospital = 'Haney Ltd'
Where Hospital = 'Ltd Haney';

Update Healthcare
Set Hospital = 'Hanna Ltd'
Where Hospital = 'Ltd Hanna';

Update Healthcare
Set Hospital = 'Hansen Ltd'
Where Hospital = 'Ltd Hansen';

Update Healthcare
Set Hospital = 'Hanson Ltd'
Where Hospital = 'Ltd Hanson';

Update Healthcare
Set Hospital = 'Hardy Ltd'
Where Hospital = 'Ltd Hardy';

Update Healthcare
Set Hospital = 'Harmon Ltd'
Where Hospital = 'Ltd Harmon';

Update Healthcare
Set Hospital = 'Harper Ltd'
Where Hospital = 'Ltd Harper';

Update Healthcare
Set Hospital = 'Harris Ltd'
Where Hospital = 'Ltd Harris';

Update Healthcare
Set Hospital = 'Harrison Ltd'
Where Hospital = 'Ltd Harrison';

Update Healthcare
Set Hospital = 'Hartman Ltd'
Where Hospital = 'Ltd Hartman';

Update Healthcare
Set Hospital = 'Hatfield Ltd'
Where Hospital = 'Ltd Hatfield';

Update Healthcare
Set Hospital = 'Hawkins Ltd'
Where Hospital = 'Ltd Hawkins';

Update Healthcare
Set Hospital = 'Haynes Ltd'
Where Hospital = 'Ltd Haynes';

Update Healthcare
Set Hospital = 'Hebert Ltd'
Where Hospital = 'Ltd Hebert';

Update Healthcare
Set Hospital = 'Henderson Ltd'
Where Hospital = 'Ltd Henderson';

Update Healthcare
Set Hospital = 'Henry Ltd'
Where Hospital = 'Ltd Henry';

Update Healthcare
Set Hospital = 'Hernandez Ltd'
Where Hospital = 'Ltd Hernandez';

Update Healthcare
Set Hospital = 'Hess Ltd'
Where Hospital = 'Ltd Hess';

Update Healthcare
Set Hospital = 'Hicks Ltd'
Where Hospital = 'Ltd Hicks';

Update Healthcare
Set Hospital = 'Higgins Ltd'
Where Hospital = 'Ltd Higgins';

Update Healthcare
Set Hospital = 'Hill Ltd'
Where Hospital = 'Ltd Hill';

Update Healthcare
Set Hospital = 'Hoffman Ltd'
Where Hospital = 'Ltd Hoffman';

Update Healthcare
Set Hospital = 'Holloway Ltd'
Where Hospital = 'Ltd Holloway';

Update Healthcare
Set Hospital = 'Holmes Ltd'
Where Hospital = 'Ltd Holmes';

Update Healthcare
Set Hospital = 'Hoover Ltd'
Where Hospital = 'Ltd Hoover';

Update Healthcare
Set Hospital = 'Hopkins Ltd'
Where Hospital = 'Ltd Hopkins';

Update Healthcare
Set Hospital = 'Horne Ltd'
Where Hospital = 'Ltd Horne';

Update Healthcare
Set Hospital = 'Horton Ltd'
Where Hospital = 'Ltd Horton';

Update Healthcare
Set Hospital = 'Houston Ltd'
Where Hospital = 'Ltd Houston';

Update Healthcare
Set Hospital = 'Howard Ltd'
Where Hospital = 'Ltd Howard';

Update Healthcare
Set Hospital = 'Howe Ltd'
Where Hospital = 'Ltd Howe';

Update Healthcare
Set Hospital = 'Howell Ltd'
Where Hospital = 'Ltd Howell';

Update Healthcare
Set Hospital = 'Huber Ltd'
Where Hospital = 'Ltd Huber';

Update Healthcare
Set Hospital = 'Huff Ltd'
Where Hospital = 'Ltd Huff';

Update Healthcare
Set Hospital = 'Hughes Ltd'
Where Hospital = 'Ltd Hughes';

Update Healthcare
Set Hospital = 'Hunt Ltd'
Where Hospital = 'Ltd Hunt';

Update Healthcare
Set Hospital = 'Huynh Ltd'
Where Hospital = 'Ltd Huynh';

Update Healthcare
Set Hospital = 'Ingram Ltd'
Where Hospital = 'Ltd Ingram';

Update Healthcare
Set Hospital = 'Jackson Ltd'
Where Hospital = 'Ltd Jackson';

Update Healthcare
Set Hospital = 'James Ltd'
Where Hospital = 'Ltd James';

Update Healthcare
Set Hospital = 'Jennings Ltd'
Where Hospital = 'Ltd Jennings';

Update Healthcare
Set Hospital = 'Jensen Ltd'
Where Hospital = 'Ltd Jensen';

Update Healthcare
Set Hospital = 'Jimenez Ltd'
Where Hospital = 'Ltd Jimenez';

Update Healthcare
Set Hospital = 'Johnson Ltd'
Where Hospital = 'Ltd Johnson';

Update Healthcare
Set Hospital = 'Jones Ltd'
Where Hospital = 'Ltd Jones';

Update Healthcare
Set Hospital = 'Jordan Ltd'
Where Hospital = 'Ltd Jordan';

Update Healthcare
Set Hospital = 'Kelley Ltd'
Where Hospital = 'Ltd Kelley';

Update Healthcare
Set Hospital = 'Kelly Ltd'
Where Hospital = 'Ltd Kelly';

Update Healthcare
Set Hospital = 'Kent Ltd'
Where Hospital = 'Ltd Kent';

Update Healthcare
Set Hospital = 'King Ltd'
Where Hospital = 'Ltd King';

Update Healthcare
Set Hospital = 'Kirk Ltd'
Where Hospital = 'Ltd Kirk';

Update Healthcare
Set Hospital = 'Knight Ltd'
Where Hospital = 'Ltd Knight';

Update Healthcare
Set Hospital = 'Knox Ltd'
Where Hospital = 'Ltd Knox';

Update Healthcare
Set Hospital = 'Koch Ltd'
Where Hospital = 'Ltd Koch';

Update Healthcare
Set Hospital = 'Kramer Ltd'
Where Hospital = 'Ltd Kramer';

Update Healthcare
Set Hospital = 'Krause Ltd'
Where Hospital = 'Ltd Krause';

Update Healthcare
Set Hospital = 'Krueger Ltd'
Where Hospital = 'Ltd Krueger';

Update Healthcare
Set Hospital = 'Lane Ltd'
Where Hospital = 'Ltd Lane';

Update Healthcare
Set Hospital = 'Larsen Ltd'
Where Hospital = 'Ltd Larsen';

Update Healthcare
Set Hospital = 'Larson Ltd'
Where Hospital = 'Ltd Larson';

Update Healthcare
Set Hospital = 'Leach Ltd'
Where Hospital = 'Ltd Leach';

Update Healthcare
Set Hospital = 'Leblanc Ltd'
Where Hospital = 'Ltd Leblanc';

Update Healthcare
Set Hospital = 'Lee Ltd'
Where Hospital = 'Ltd Lee';

Update Healthcare
Set Hospital = 'Leonard Ltd'
Where Hospital = 'Ltd Leonard';

Update Healthcare
Set Hospital = 'Lester Ltd'
Where Hospital = 'Ltd Lester';

Update Healthcare
Set Hospital = 'Levy Ltd'
Where Hospital = 'Ltd Levy';

Update Healthcare
Set Hospital = 'Lewis Ltd'
Where Hospital = 'Ltd Lewis';

Update Healthcare
Set Hospital = 'Lin Ltd'
Where Hospital = 'Ltd Lin';

Update Healthcare
Set Hospital = 'Lindsey Ltd'
Where Hospital = 'Ltd Lindsey';

Update Healthcare
Set Hospital = 'Liu Ltd'
Where Hospital = 'Ltd Liu';

Update Healthcare
Set Hospital = 'Lloyd Ltd'
Where Hospital = 'Ltd Lloyd';

Update Healthcare
Set Hospital = 'Logan Ltd'
Where Hospital = 'Ltd Logan';

Update Healthcare
Set Hospital = 'Long Ltd'
Where Hospital = 'Ltd Long';

Update Healthcare
Set Hospital = 'Lopez Ltd'
Where Hospital = 'Ltd Lopez';

Update Healthcare
Set Hospital = 'Lowe Ltd'
Where Hospital = 'Ltd Lowe';

Update Healthcare
Set Hospital = 'Lucero Ltd'
Where Hospital = 'Ltd Lucero';

Update Healthcare
Set Hospital = 'Lynch Ltd'
Where Hospital = 'Ltd Lynch';

Update Healthcare
Set Hospital = 'Lyons Ltd'
Where Hospital = 'Ltd Lyons';

Update Healthcare
Set Hospital = 'Mack Ltd'
Where Hospital = 'Ltd Mack';

Update Healthcare
Set Hospital = 'Madden Ltd'
Where Hospital = 'Ltd Madden';

Update Healthcare
Set Hospital = 'Mahoney Ltd'
Where Hospital = 'Ltd Mahoney';

Update Healthcare
Set Hospital = 'Maldonado Ltd'
Where Hospital = 'Ltd Maldonado';

Update Healthcare
Set Hospital = 'Malone Ltd'
Where Hospital = 'Ltd Malone';

Update Healthcare
Set Hospital = 'Mann Ltd'
Where Hospital = 'Ltd Mann';

Update Healthcare
Set Hospital = 'Manning Ltd'
Where Hospital = 'Ltd Manning';

Update Healthcare
Set Hospital = 'Marquez Ltd'
Where Hospital = 'Ltd Marquez';

Update Healthcare
Set Hospital = 'Marshall Ltd'
Where Hospital = 'Ltd Marshall';

Update Healthcare
Set Hospital = 'Martin Ltd'
Where Hospital = 'Ltd Martin';

Update Healthcare
Set Hospital = 'Martinez Ltd'
Where Hospital = 'Ltd Martinez';

Update Healthcare
Set Hospital = 'Mason Ltd'
Where Hospital = 'Ltd Mason';

Update Healthcare
Set Hospital = 'Massey Ltd'
Where Hospital = 'Ltd Massey';

Update Healthcare
Set Hospital = 'Mathews Ltd'
Where Hospital = 'Ltd Mathews';

Update Healthcare
Set Hospital = 'Mathis Ltd'
Where Hospital = 'Ltd Mathis';

Update Healthcare
Set Hospital = 'Maxwell Ltd'
Where Hospital = 'Ltd Maxwell';

Update Healthcare
Set Hospital = 'May Ltd'
Where Hospital = 'Ltd May';

Update Healthcare
Set Hospital = 'Mccann Ltd'
Where Hospital = 'Ltd Mccann';

Update Healthcare
Set Hospital = 'Mccarthy Ltd'
Where Hospital = 'Ltd Mccarthy';

Update Healthcare
Set Hospital = 'Mccarty Ltd'
Where Hospital = 'Ltd Mccarty';

Update Healthcare
Set Hospital = 'Mcclure Ltd'
Where Hospital = 'Ltd Mcclure';

Update Healthcare
Set Hospital = 'Mccormick Ltd'
Where Hospital = 'Ltd Mccormick';

Update Healthcare
Set Hospital = 'Mcdonald Ltd'
Where Hospital = 'Ltd Mcdonald';

Update Healthcare
Set Hospital = 'Mcintosh Ltd'
Where Hospital = 'Ltd Mcintosh';

Update Healthcare
Set Hospital = 'Mckenzie Ltd'
Where Hospital = 'Ltd Mckenzie';

Update Healthcare
Set Hospital = 'Mcknight Ltd'
Where Hospital = 'Ltd Mcknight';

Update Healthcare
Set Hospital = 'Mclaughlin Ltd'
Where Hospital = 'Ltd Mclaughlin';

Update Healthcare
Set Hospital = 'Mclean Ltd'
Where Hospital = 'Ltd Mclean';

Update Healthcare
Set Hospital = 'Mcmahon Ltd'
Where Hospital = 'Ltd Mcmahon';

Update Healthcare
Set Hospital = 'Mcneil Ltd'
Where Hospital = 'Ltd Mcneil';

Update Healthcare
Set Hospital = 'Melton Ltd'
Where Hospital = 'Ltd Melton';

Update Healthcare
Set Hospital = 'Mendez Ltd'
Where Hospital = 'Ltd Mendez';

Update Healthcare
Set Hospital = 'Mendoza Ltd'
Where Hospital = 'Ltd Mendoza';

Update Healthcare
Set Hospital = 'Mercado Ltd'
Where Hospital = 'Ltd Mercado';

Update Healthcare
Set Hospital = 'Meyer Ltd'
Where Hospital = 'Ltd Meyer';

Update Healthcare
Set Hospital = 'Meyers Ltd'
Where Hospital = 'Ltd Meyers';

Update Healthcare
Set Hospital = 'Miles Ltd'
Where Hospital = 'Ltd Miles';

Update Healthcare
Set Hospital = 'Miller Ltd'
Where Hospital = 'Ltd Miller';

Update Healthcare
Set Hospital = 'Mills Ltd'
Where Hospital = 'Ltd Mills';

Update Healthcare
Set Hospital = 'Mitchell Ltd'
Where Hospital = 'Ltd Mitchell';

Update Healthcare
Set Hospital = 'Montgomery Ltd'
Where Hospital = 'Ltd Montgomery';

Update Healthcare
Set Hospital = 'Moore Ltd'
Where Hospital = 'Ltd Moore';

Update Healthcare
Set Hospital = 'Morales Ltd'
Where Hospital = 'Ltd Morales';

Update Healthcare
Set Hospital = 'Moran Ltd'
Where Hospital = 'Ltd Moran';

Update Healthcare
Set Hospital = 'Moreno Ltd'
Where Hospital = 'Ltd Moreno';

Update Healthcare
Set Hospital = 'Morgan Ltd'
Where Hospital = 'Ltd Morgan';

Update Healthcare
Set Hospital = 'Morrison Ltd'
Where Hospital = 'Ltd Morrison';

Update Healthcare
Set Hospital = 'Morrow Ltd'
Where Hospital = 'Ltd Morrow';

Update Healthcare
Set Hospital = 'Moses Ltd'
Where Hospital = 'Ltd Moses';

Update Healthcare
Set Hospital = 'Mosley Ltd'
Where Hospital = 'Ltd Mosley';

Update Healthcare
Set Hospital = 'Moyer Ltd'
Where Hospital = 'Ltd Moyer';

Update Healthcare
Set Hospital = 'Mueller Ltd'
Where Hospital = 'Ltd Mueller';

Update Healthcare
Set Hospital = 'Mullen Ltd'
Where Hospital = 'Ltd Mullen';

Update Healthcare
Set Hospital = 'Murphy Ltd'
Where Hospital = 'Ltd Murphy';

Update Healthcare
Set Hospital = 'Murray Ltd'
Where Hospital = 'Ltd Murray';

Update Healthcare
Set Hospital = 'Myers Ltd'
Where Hospital = 'Ltd Myers';

Update Healthcare
Set Hospital = 'Navarro Ltd'
Where Hospital = 'Ltd Navarro';

Update Healthcare
Set Hospital = 'Neal Ltd'
Where Hospital = 'Ltd Neal';

Update Healthcare
Set Hospital = 'Nelson Ltd'
Where Hospital = 'Ltd Nelson';

Update Healthcare
Set Hospital = 'Newman Ltd'
Where Hospital = 'Ltd Newman';

Update Healthcare
Set Hospital = 'Nguyen Ltd'
Where Hospital = 'Ltd Nguyen';

Update Healthcare
Set Hospital = 'Nicholson Ltd'
Where Hospital = 'Ltd Nicholson';

Update Healthcare
Set Hospital = 'Nolan Ltd'
Where Hospital = 'Ltd Nolan';

Update Healthcare
Set Hospital = 'Norman Ltd'
Where Hospital = 'Ltd Norman';

Update Healthcare
Set Hospital = 'Obrien Ltd'
Where Hospital = 'Ltd Obrien';

Update Healthcare
Set Hospital = 'Ochoa Ltd'
Where Hospital = 'Ltd Ochoa';

Update Healthcare
Set Hospital = 'Oliver Ltd'
Where Hospital = 'Ltd Oliver';

Update Healthcare
Set Hospital = 'Olson Ltd'
Where Hospital = 'Ltd Olson';

Update Healthcare
Set Hospital = 'Oneill Ltd'
Where Hospital = 'Ltd Oneill';

Update Healthcare
Set Hospital = 'Orozco Ltd'
Where Hospital = 'Ltd Orozco';

Update Healthcare
Set Hospital = 'Orr Ltd'
Where Hospital = 'Ltd Orr';

Update Healthcare
Set Hospital = 'Ortega Ltd'
Where Hospital = 'Ltd Ortega';

Update Healthcare
Set Hospital = 'Owens Ltd'
Where Hospital = 'Ltd Owens';

Update Healthcare
Set Hospital = 'Page Ltd'
Where Hospital = 'Ltd Page';

Update Healthcare
Set Hospital = 'Palmer Ltd'
Where Hospital = 'Ltd Palmer';

Update Healthcare
Set Hospital = 'Park Ltd'
Where Hospital = 'Ltd Park';

Update Healthcare
Set Hospital = 'Parker Ltd'
Where Hospital = 'Ltd Parker';

Update Healthcare
Set Hospital = 'Parks Ltd'
Where Hospital = 'Ltd Parks';

Update Healthcare
Set Hospital = 'Parrish Ltd'
Where Hospital = 'Ltd Parrish';

Update Healthcare
Set Hospital = 'Parsons Ltd'
Where Hospital = 'Ltd Parsons';

Update Healthcare
Set Hospital = 'Patel Ltd'
Where Hospital = 'Ltd Patel';

Update Healthcare
Set Hospital = 'Patrick Ltd'
Where Hospital = 'Ltd Patrick';

Update Healthcare
Set Hospital = 'Patterson Ltd'
Where Hospital = 'Ltd Patterson';

Update Healthcare
Set Hospital = 'Pearson Ltd'
Where Hospital = 'Ltd Pearson';

Update Healthcare
Set Hospital = 'Peck Ltd'
Where Hospital = 'Ltd Peck';

Update Healthcare
Set Hospital = 'Pena Ltd'
Where Hospital = 'Ltd Pena';

Update Healthcare
Set Hospital = 'Perez Ltd'
Where Hospital = 'Ltd Perez';

Update Healthcare
Set Hospital = 'Perry Ltd'
Where Hospital = 'Ltd Perry';

Update Healthcare
Set Hospital = 'Peters Ltd'
Where Hospital = 'Ltd Peters';

Update Healthcare
Set Hospital = 'Peterson Ltd'
Where Hospital = 'Ltd Peterson';

Update Healthcare
Set Hospital = 'Phillips Ltd'
Where Hospital = 'Ltd Phillips';

Update Healthcare
Set Hospital = 'Pierce Ltd'
Where Hospital = 'Ltd Pierce';

Update Healthcare
Set Hospital = 'Poole Ltd'
Where Hospital = 'Ltd Poole';

Update Healthcare
Set Hospital = 'Pope Ltd'
Where Hospital = 'Ltd Pope';

Update Healthcare
Set Hospital = 'Porter Ltd'
Where Hospital = 'Ltd Porter';

Update Healthcare
Set Hospital = 'Potter Ltd'
Where Hospital = 'Ltd Potter';

Update Healthcare
Set Hospital = 'Powell Ltd'
Where Hospital = 'Ltd Powell';

Update Healthcare
Set Hospital = 'Powers Ltd'
Where Hospital = 'Ltd Powers';

Update Healthcare
Set Hospital = 'Pratt Ltd'
Where Hospital = 'Ltd Pratt';

Update Healthcare
Set Hospital = 'Preston Ltd'
Where Hospital = 'Ltd Preston';

Update Healthcare
Set Hospital = 'Proctor Ltd'
Where Hospital = 'Ltd Proctor';

Update Healthcare
Set Hospital = 'Ramirez Ltd'
Where Hospital = 'Ltd Ramirez';

Update Healthcare
Set Hospital = 'Ramos Ltd'
Where Hospital = 'Ltd Ramos';

Update Healthcare
Set Hospital = 'Rangel Ltd'
Where Hospital = 'Ltd Rangel';

Update Healthcare
Set Hospital = 'Ray Ltd'
Where Hospital = 'Ltd Ray';

Update Healthcare
Set Hospital = 'Reed Ltd'
Where Hospital = 'Ltd Reed';

Update Healthcare
Set Hospital = 'Reese Ltd'
Where Hospital = 'Ltd Reese';

Update Healthcare
Set Hospital = 'Reeves Ltd'
Where Hospital = 'Ltd Reeves';

Update Healthcare
Set Hospital = 'Reyes Ltd'
Where Hospital = 'Ltd Reyes';

Update Healthcare
Set Hospital = 'Reynolds Ltd'
Where Hospital = 'Ltd Reynolds';

Update Healthcare
Set Hospital = 'Rice Ltd'
Where Hospital = 'Ltd Rice';

Update Healthcare
Set Hospital = 'Rich Ltd'
Where Hospital = 'Ltd Rich';

Update Healthcare
Set Hospital = 'Richard Ltd'
Where Hospital = 'Ltd Richard';

Update Healthcare
Set Hospital = 'Richardson Ltd'
Where Hospital = 'Ltd Richardson';

Update Healthcare
Set Hospital = 'Richmond Ltd'
Where Hospital = 'Ltd Richmond';

Update Healthcare
Set Hospital = 'Rios Ltd'
Where Hospital = 'Ltd Rios';

Update Healthcare
Set Hospital = 'Ritter Ltd'
Where Hospital = 'Ltd Ritter';

Update Healthcare
Set Hospital = 'Rivas Ltd'
Where Hospital = 'Ltd Rivas';

Update Healthcare
Set Hospital = 'Rivera Ltd'
Where Hospital = 'Ltd Rivera';

Update Healthcare
Set Hospital = 'Roach Ltd'
Where Hospital = 'Ltd Roach';

Update Healthcare
Set Hospital = 'Robbins Ltd'
Where Hospital = 'Ltd Robbins';

Update Healthcare
Set Hospital = 'Roberts Ltd'
Where Hospital = 'Ltd Roberts';

Update Healthcare
Set Hospital = 'Robertson Ltd'
Where Hospital = 'Ltd Robertson';

Update Healthcare
Set Hospital = 'Robinson Ltd'
Where Hospital = 'Ltd Robinson';

Update Healthcare
Set Hospital = 'Robles Ltd'
Where Hospital = 'Ltd Robles';

Update Healthcare
Set Hospital = 'Rodgers Ltd'
Where Hospital = 'Ltd Rodgers';

Update Healthcare
Set Hospital = 'Rodriguez Ltd'
Where Hospital = 'Ltd Rodriguez';

Update Healthcare
Set Hospital = 'Rogers Ltd'
Where Hospital = 'Ltd Rogers';

Update Healthcare
Set Hospital = 'Roman Ltd'
Where Hospital = 'Ltd Roman';

Update Healthcare
Set Hospital = 'Romero Ltd'
Where Hospital = 'Ltd Romero';

Update Healthcare
Set Hospital = 'Rosales Ltd'
Where Hospital = 'Ltd Rosales';

Update Healthcare
Set Hospital = 'Rose Ltd'
Where Hospital = 'Ltd Rose';

Update Healthcare
Set Hospital = 'Ross Ltd'
Where Hospital = 'Ltd Ross';

Update Healthcare
Set Hospital = 'Ruiz Ltd'
Where Hospital = 'Ltd Ruiz';

Update Healthcare
Set Hospital = 'Russell Ltd'
Where Hospital = 'Ltd Russell';

Update Healthcare
Set Hospital = 'Salas Ltd'
Where Hospital = 'Ltd Salas';

Update Healthcare
Set Hospital = 'Salazar Ltd'
Where Hospital = 'Ltd Salazar';

Update Healthcare
Set Hospital = 'Salinas Ltd'
Where Hospital = 'Ltd Salinas';

Update Healthcare
Set Hospital = 'Sampson Ltd'
Where Hospital = 'Ltd Sampson';

Update Healthcare
Set Hospital = 'Sanchez Ltd'
Where Hospital = 'Ltd Sanchez';

Update Healthcare
Set Hospital = 'Sanders Ltd'
Where Hospital = 'Ltd Sanders';

Update Healthcare
Set Hospital = 'Sandoval Ltd'
Where Hospital = 'Ltd Sandoval';

Update Healthcare
Set Hospital = 'Santiago Ltd'
Where Hospital = 'Ltd Santiago';

Update Healthcare
Set Hospital = 'Santos Ltd'
Where Hospital = 'Ltd Santos';

Update Healthcare
Set Hospital = 'Saunders Ltd'
Where Hospital = 'Ltd Saunders';

Update Healthcare
Set Hospital = 'Schmidt Ltd'
Where Hospital = 'Ltd Schmidt';

Update Healthcare
Set Hospital = 'Schmitt Ltd'
Where Hospital = 'Ltd Schmitt';

Update Healthcare
Set Hospital = 'Schroeder Ltd'
Where Hospital = 'Ltd Schroeder';

Update Healthcare
Set Hospital = 'Schultz Ltd'
Where Hospital = 'Ltd Schultz';

Update Healthcare
Set Hospital = 'Schwartz Ltd'
Where Hospital = 'Ltd Schwartz';

Update Healthcare
Set Hospital = 'Scott Ltd'
Where Hospital = 'Ltd Scott';

Update Healthcare
Set Hospital = 'Sellers Ltd'
Where Hospital = 'Ltd Sellers';

Update Healthcare
Set Hospital = 'Shah Ltd'
Where Hospital = 'Ltd Shah';

Update Healthcare
Set Hospital = 'Shannon Ltd'
Where Hospital = 'Ltd Shannon';

Update Healthcare
Set Hospital = 'Sharp Ltd'
Where Hospital = 'Ltd Sharp';

Update Healthcare
Set Hospital = 'Shaw Ltd'
Where Hospital = 'Ltd Shaw';

Update Healthcare
Set Hospital = 'Shelton Ltd'
Where Hospital = 'Ltd Shelton';

Update Healthcare
Set Hospital = 'Shepard Ltd'
Where Hospital = 'Ltd Shepard';

Update Healthcare
Set Hospital = 'Sherman Ltd'
Where Hospital = 'Ltd Sherman';

Update Healthcare
Set Hospital = 'Silva Ltd'
Where Hospital = 'Ltd Silva';

Update Healthcare
Set Hospital = 'Simmons Ltd'
Where Hospital = 'Ltd Simmons';

Update Healthcare
Set Hospital = 'Simon Ltd'
Where Hospital = 'Ltd Simon';

Update Healthcare
Set Hospital = 'Simpson Ltd'
Where Hospital = 'Ltd Simpson';

Update Healthcare
Set Hospital = 'Sims Ltd'
Where Hospital = 'Ltd Sims';

Update Healthcare
Set Hospital = 'Singh Ltd'
Where Hospital = 'Ltd Singh';

Update Healthcare
Set Hospital = 'Singleton Ltd'
Where Hospital = 'Ltd Singleton';

Update Healthcare
Set Hospital = 'Skinner Ltd'
Where Hospital = 'Ltd Skinner';

Update Healthcare
Set Hospital = 'Smith Ltd'
Where Hospital = 'Ltd Smith';

Update Healthcare
Set Hospital = 'Solis Ltd'
Where Hospital = 'Ltd Solis';

Update Healthcare
Set Hospital = 'Solomon Ltd'
Where Hospital = 'Ltd Solomon';

Update Healthcare
Set Hospital = 'Soto Ltd'
Where Hospital = 'Ltd Soto';

Update Healthcare
Set Hospital = 'Spencer Ltd'
Where Hospital = 'Ltd Spencer';

Update Healthcare
Set Hospital = 'Stanton Ltd'
Where Hospital = 'Ltd Stanton';

Update Healthcare
Set Hospital = 'Steele Ltd'
Where Hospital = 'Ltd Steele';

Update Healthcare
Set Hospital = 'Stein Ltd'
Where Hospital = 'Ltd Stein';

Update Healthcare
Set Hospital = 'Stephens Ltd'
Where Hospital = 'Ltd Stephens';

Update Healthcare
Set Hospital = 'Stephenson Ltd'
Where Hospital = 'Ltd Stephenson';

Update Healthcare
Set Hospital = 'Stevens Ltd'
Where Hospital = 'Ltd Stevens';

Update Healthcare
Set Hospital = 'Stevenson Ltd'
Where Hospital = 'Ltd Stevenson';

Update Healthcare
Set Hospital = 'Stewart Ltd'
Where Hospital = 'Ltd Stewart';

Update Healthcare
Set Hospital = 'Stone Ltd'
Where Hospital = 'Ltd Stone';

Update Healthcare
Set Hospital = 'Strong Ltd'
Where Hospital = 'Ltd Strong';

Update Healthcare
Set Hospital = 'Suarez Ltd'
Where Hospital = 'Ltd Suarez';

Update Healthcare
Set Hospital = 'Sullivan Ltd'
Where Hospital = 'Ltd Sullivan';

Update Healthcare
Set Hospital = 'Sutton Ltd'
Where Hospital = 'Ltd Sutton';

Update Healthcare
Set Hospital = 'Sweeney Ltd'
Where Hospital = 'Ltd Sweeney';

Update Healthcare
Set Hospital = 'Tanner Ltd'
Where Hospital = 'Ltd Tanner';

Update Healthcare
Set Hospital = 'Tate Ltd'
Where Hospital = 'Ltd Tate';

Update Healthcare
Set Hospital = 'Taylor Ltd'
Where Hospital = 'Ltd Taylor';

Update Healthcare
Set Hospital = 'Thomas Ltd'
Where Hospital = 'Ltd Thomas';

Update Healthcare
Set Hospital = 'Thompson Ltd'
Where Hospital = 'Ltd Thompson';

Update Healthcare
Set Hospital = 'Todd Ltd'
Where Hospital = 'Ltd Todd';

Update Healthcare
Set Hospital = 'Torres Ltd'
Where Hospital = 'Ltd Torres';

Update Healthcare
Set Hospital = 'Townsend Ltd'
Where Hospital = 'Ltd Townsend';

Update Healthcare
Set Hospital = 'Tran Ltd'
Where Hospital = 'Ltd Tran';

Update Healthcare
Set Hospital = 'Trujillo Ltd'
Where Hospital = 'Ltd Trujillo';

Update Healthcare
Set Hospital = 'Tucker Ltd'
Where Hospital = 'Ltd Tucker';

Update Healthcare
Set Hospital = 'Turner Ltd'
Where Hospital = 'Ltd Turner';

Update Healthcare
Set Hospital = 'Tyler Ltd'
Where Hospital = 'Ltd Tyler';

Update Healthcare
Set Hospital = 'Underwood Ltd'
Where Hospital = 'Ltd Underwood';

Update Healthcare
Set Hospital = 'Valentine Ltd'
Where Hospital = 'Ltd Valentine';

Update Healthcare
Set Hospital = 'Vang Ltd'
Where Hospital = 'Ltd Vang';

Update Healthcare
Set Hospital = 'Vargas Ltd'
Where Hospital = 'Ltd Vargas';

Update Healthcare
Set Hospital = 'Vasquez Ltd'
Where Hospital = 'Ltd Vasquez';

Update Healthcare
Set Hospital = 'Vazquez Ltd'
Where Hospital = 'Ltd Vazquez';

Update Healthcare
Set Hospital = 'Vega Ltd'
Where Hospital = 'Ltd Vega';

Update Healthcare
Set Hospital = 'Velasquez Ltd'
Where Hospital = 'Ltd Velasquez';

Update Healthcare
Set Hospital = 'Villa Ltd'
Where Hospital = 'Ltd Villa';

Update Healthcare
Set Hospital = 'Villanueva Ltd'
Where Hospital = 'Ltd Villanueva';

Update Healthcare
Set Hospital = 'Wagner Ltd'
Where Hospital = 'Ltd Wagner';

Update Healthcare
Set Hospital = 'Walker Ltd'
Where Hospital = 'Ltd Walker';

Update Healthcare
Set Hospital = 'Wallace Ltd'
Where Hospital = 'Ltd Wallace';

Update Healthcare
Set Hospital = 'Walters Ltd'
Where Hospital = 'Ltd Walters';

Update Healthcare
Set Hospital = 'Walton Ltd'
Where Hospital = 'Ltd Walton';

Update Healthcare
Set Hospital = 'Wang Ltd'
Where Hospital = 'Ltd Wang';

Update Healthcare
Set Hospital = 'Ward Ltd'
Where Hospital = 'Ltd Ward';

Update Healthcare
Set Hospital = 'Warner Ltd'
Where Hospital = 'Ltd Warner';

Update Healthcare
Set Hospital = 'Warren Ltd'
Where Hospital = 'Ltd Warren';

Update Healthcare
Set Hospital = 'Washington Ltd'
Where Hospital = 'Ltd Washington';

Update Healthcare
Set Hospital = 'Waters Ltd'
Where Hospital = 'Ltd Waters';

Update Healthcare
Set Hospital = 'Watson Ltd'
Where Hospital = 'Ltd Watson';

Update Healthcare
Set Hospital = 'Watts Ltd'
Where Hospital = 'Ltd Watts';

Update Healthcare
Set Hospital = 'Weaver Ltd'
Where Hospital = 'Ltd Weaver';

Update Healthcare
Set Hospital = 'Webb Ltd'
Where Hospital = 'Ltd Webb';

Update Healthcare
Set Hospital = 'Weber Ltd'
Where Hospital = 'Ltd Weber';

Update Healthcare
Set Hospital = 'Welch Ltd'
Where Hospital = 'Ltd Welch';

Update Healthcare
Set Hospital = 'Wells Ltd'
Where Hospital = 'Ltd Wells';

Update Healthcare
Set Hospital = 'West Ltd'
Where Hospital = 'Ltd West';

Update Healthcare
Set Hospital = 'Wheeler Ltd'
Where Hospital = 'Ltd Wheeler';

Update Healthcare
Set Hospital = 'White Ltd'
Where Hospital = 'Ltd White';

Update Healthcare
Set Hospital = 'Whitehead Ltd'
Where Hospital = 'Ltd Whitehead';

Update Healthcare
Set Hospital = 'Wilcox Ltd'
Where Hospital = 'Ltd Wilcox';

Update Healthcare
Set Hospital = 'Wilkerson Ltd'
Where Hospital = 'Ltd Wilkerson';

Update Healthcare
Set Hospital = 'Wilkins Ltd'
Where Hospital = 'Ltd Wilkins';

Update Healthcare
Set Hospital = 'Wilkinson Ltd'
Where Hospital = 'Ltd Wilkinson';

Update Healthcare
Set Hospital = 'Williams Ltd'
Where Hospital = 'Ltd Williams';

Update Healthcare
Set Hospital = 'Wilson Ltd'
Where Hospital = 'Ltd Wilson';

Update Healthcare
Set Hospital = 'Wise Ltd'
Where Hospital = 'Ltd Wise';

Update Healthcare
Set Hospital = 'Wood Ltd'
Where Hospital = 'Ltd Wood';

Update Healthcare
Set Hospital = 'Woodard Ltd'
Where Hospital = 'Ltd Woodard';

Update Healthcare
Set Hospital = 'Woods Ltd'
Where Hospital = 'Ltd Woods';

Update Healthcare
Set Hospital = 'Wright Ltd'
Where Hospital = 'Ltd Wright';

Update Healthcare
Set Hospital = 'Wu Ltd'
Where Hospital = 'Ltd Wu';

Update Healthcare
Set Hospital = 'Wyatt Ltd'
Where Hospital = 'Ltd Wyatt';

Update Healthcare
Set Hospital = 'Yang Ltd'
Where Hospital = 'Ltd Yang';

Update Healthcare
Set Hospital = 'York Ltd'
Where Hospital = 'Ltd York';

Update Healthcare
Set Hospital = 'Young Ltd'
Where Hospital = 'Ltd Young';

Update Healthcare
Set Hospital = 'Zamora Ltd'
Where Hospital = 'Ltd Zamora';

Update Healthcare
Set Hospital = 'Zimmerman Ltd'
Where Hospital = 'Ltd Zimmerman';

Update Healthcare
Set Hospital = 'Zuniga Ltd'
Where Hospital = 'Ltd Zuniga';

Update Healthcare
Set Hospital = 'Abbott Inc'
Where Hospital = 'Inc Abbott';

Update Healthcare
Set Hospital = 'Acevedo Inc'
Where Hospital = 'Inc Acevedo';

Update Healthcare
Set Hospital = 'Acosta Inc'
Where Hospital = 'Inc Acosta';

Update Healthcare
Set Hospital = 'Adams Inc'
Where Hospital = 'Inc Adams';

Update Healthcare
Set Hospital = 'Adkins Inc'
Where Hospital = 'Inc Adkins';

Update Healthcare
Set Hospital = 'Aguilar Inc'
Where Hospital = 'Inc Aguilar';

Update Healthcare
Set Hospital = 'Aguirre Inc'
Where Hospital = 'Inc Aguirre';

Update Healthcare
Set Hospital = 'Alexander Inc'
Where Hospital = 'Inc Alexander';

Update Healthcare
Set Hospital = 'Ali Inc'
Where Hospital = 'Inc Ali';

Update Healthcare
Set Hospital = 'Allen Inc'
Where Hospital = 'Inc Allen';

Update Healthcare
Set Hospital = 'Alvarado Inc'
Where Hospital = 'Inc Alvarado';

Update Healthcare
Set Hospital = 'Alvarez Inc'
Where Hospital = 'Inc Alvarez';

Update Healthcare
Set Hospital = 'Anderson Inc'
Where Hospital = 'Inc Anderson';

Update Healthcare
Set Hospital = 'Andrews Inc'
Where Hospital = 'Inc Andrews';

Update Healthcare
Set Hospital = 'Armstrong Inc'
Where Hospital = 'Inc Armstrong';

Update Healthcare
Set Hospital = 'Arnold Inc'
Where Hospital = 'Inc Arnold';

Update Healthcare
Set Hospital = 'Avila Inc'
Where Hospital = 'Inc Avila';

Update Healthcare
Set Hospital = 'Ayala Inc'
Where Hospital = 'Inc Ayala';

Update Healthcare
Set Hospital = 'Bailey Inc'
Where Hospital = 'Inc Bailey';

Update Healthcare
Set Hospital = 'Baker Inc'
Where Hospital = 'Inc Baker';

Update Healthcare
Set Hospital = 'Baldwin Inc'
Where Hospital = 'Inc Baldwin';

Update Healthcare
Set Hospital = 'Banks Inc'
Where Hospital = 'Inc Banks';

Update Healthcare
Set Hospital = 'Barker Inc'
Where Hospital = 'Inc Barker';

Update Healthcare
Set Hospital = 'Barnes Inc'
Where Hospital = 'Inc Barnes';

Update Healthcare
Set Hospital = 'Barnett Inc'
Where Hospital = 'Inc Barnett';

Update Healthcare
Set Hospital = 'Barrett Inc'
Where Hospital = 'Inc Barrett';

Update Healthcare
Set Hospital = 'Bauer Inc'
Where Hospital = 'Inc Bauer';

Update Healthcare
Set Hospital = 'Bautista Inc'
Where Hospital = 'Inc Bautista';

Update Healthcare
Set Hospital = 'Beasley Inc'
Where Hospital = 'Inc Beasley';

Update Healthcare
Set Hospital = 'Beck Inc'
Where Hospital = 'Inc Beck';

Update Healthcare
Set Hospital = 'Becker Inc'
Where Hospital = 'Inc Becker';

Update Healthcare
Set Hospital = 'Bell Inc'
Where Hospital = 'Inc Bell';

Update Healthcare
Set Hospital = 'Benjamin Inc'
Where Hospital = 'Inc Benjamin';

Update Healthcare
Set Hospital = 'Bennett Inc'
Where Hospital = 'Inc Bennett';

Update Healthcare
Set Hospital = 'Bird Inc'
Where Hospital = 'Inc Bird';

Update Healthcare
Set Hospital = 'Bishop Inc'
Where Hospital = 'Inc Bishop';

Update Healthcare
Set Hospital = 'Black Inc'
Where Hospital = 'Inc Black';

Update Healthcare
Set Hospital = 'Blackwell Inc'
Where Hospital = 'Inc Blackwell';

Update Healthcare
Set Hospital = 'Blair Inc'
Where Hospital = 'Inc Blair';

Update Healthcare
Set Hospital = 'Blake Inc'
Where Hospital = 'Inc Blake';

Update Healthcare
Set Hospital = 'Bowman Inc'
Where Hospital = 'Inc Bowman';

Update Healthcare
Set Hospital = 'Boyd Inc'
Where Hospital = 'Inc Boyd';

Update Healthcare
Set Hospital = 'Boyer Inc'
Where Hospital = 'Inc Boyer';

Update Healthcare
Set Hospital = 'Bradley Inc'
Where Hospital = 'Inc Bradley';

Update Healthcare
Set Hospital = 'Brandt Inc'
Where Hospital = 'Inc Brandt';

Update Healthcare
Set Hospital = 'Bray Inc'
Where Hospital = 'Inc Bray';

Update Healthcare
Set Hospital = 'Brewer Inc'
Where Hospital = 'Inc Brewer';

Update Healthcare
Set Hospital = 'Brock Inc'
Where Hospital = 'Inc Brock';

Update Healthcare
Set Hospital = 'Brooks Inc'
Where Hospital = 'Inc Brooks';

Update Healthcare
Set Hospital = 'Brown Inc'
Where Hospital = 'Inc Brown';

Update Healthcare
Set Hospital = 'Bryan Inc'
Where Hospital = 'Inc Bryan';

Update Healthcare
Set Hospital = 'Bryant Inc'
Where Hospital = 'Inc Bryant';

Update Healthcare
Set Hospital = 'Buchanan Inc'
Where Hospital = 'Inc Buchanan';

Update Healthcare
Set Hospital = 'Burgess Inc'
Where Hospital = 'Inc Burgess';

Update Healthcare
Set Hospital = 'Burnett Inc'
Where Hospital = 'Inc Burnett';

Update Healthcare
Set Hospital = 'Burns Inc'
Where Hospital = 'Inc Burns';

Update Healthcare
Set Hospital = 'Burton Inc'
Where Hospital = 'Inc Burton';

Update Healthcare
Set Hospital = 'Bush Inc'
Where Hospital = 'Inc Bush';

Update Healthcare
Set Hospital = 'Butler Inc'
Where Hospital = 'Inc Butler';

Update Healthcare
Set Hospital = 'Byrd Inc'
Where Hospital = 'Inc Byrd';

Update Healthcare
Set Hospital = 'Cabrera Inc'
Where Hospital = 'Inc Cabrera';

Update Healthcare
Set Hospital = 'Caldwell Inc'
Where Hospital = 'Inc Caldwell';

Update Healthcare
Set Hospital = 'Camacho Inc'
Where Hospital = 'Inc Camacho';

Update Healthcare
Set Hospital = 'Cameron Inc'
Where Hospital = 'Inc Cameron';

Update Healthcare
Set Hospital = 'Campbell Inc'
Where Hospital = 'Inc Campbell';

Update Healthcare
Set Hospital = 'Cannon Inc'
Where Hospital = 'Inc Cannon';

Update Healthcare
Set Hospital = 'Cantu Inc'
Where Hospital = 'Inc Cantu';

Update Healthcare
Set Hospital = 'Cardenas Inc'
Where Hospital = 'Inc Cardenas';

Update Healthcare
Set Hospital = 'Carey Inc'
Where Hospital = 'Inc Carey';

Update Healthcare
Set Hospital = 'Carlson Inc'
Where Hospital = 'Inc Carlson';

Update Healthcare
Set Hospital = 'Carpenter Inc'
Where Hospital = 'Inc Carpenter';

Update Healthcare
Set Hospital = 'Carr Inc'
Where Hospital = 'Inc Carr';

Update Healthcare
Set Hospital = 'Carrillo Inc'
Where Hospital = 'Inc Carrillo';

Update Healthcare
Set Hospital = 'Carroll Inc'
Where Hospital = 'Inc Carroll';

Update Healthcare
Set Hospital = 'Carson Inc'
Where Hospital = 'Inc Carson';

Update Healthcare
Set Hospital = 'Carter Inc'
Where Hospital = 'Inc Carter';

Update Healthcare
Set Hospital = 'Casey Inc'
Where Hospital = 'Inc Casey';

Update Healthcare
Set Hospital = 'Castillo Inc'
Where Hospital = 'Inc Castillo';

Update Healthcare
Set Hospital = 'Chan Inc'
Where Hospital = 'Inc Chan';

Update Healthcare
Set Hospital = 'Chandler Inc'
Where Hospital = 'Inc Chandler';

Update Healthcare
Set Hospital = 'Chapman Inc'
Where Hospital = 'Inc Chapman';

Update Healthcare
Set Hospital = 'Chen Inc'
Where Hospital = 'Inc Chen';

Update Healthcare
Set Hospital = 'Cherry Inc'
Where Hospital = 'Inc Cherry';

Update Healthcare
Set Hospital = 'Church Inc'
Where Hospital = 'Inc Church';

Update Healthcare
Set Hospital = 'Cisneros Inc'
Where Hospital = 'Inc Cisneros';

Update Healthcare
Set Hospital = 'Clark Inc'
Where Hospital = 'Inc Clark';

Update Healthcare
Set Hospital = 'Cline Inc'
Where Hospital = 'Inc Cline';

Update Healthcare
Set Hospital = 'Coffey Inc'
Where Hospital = 'Inc Coffey';

Update Healthcare
Set Hospital = 'Cole Inc'
Where Hospital = 'Inc Cole';

Update Healthcare
Set Hospital = 'Coleman Inc'
Where Hospital = 'Inc Coleman';

Update Healthcare
Set Hospital = 'Collins Inc'
Where Hospital = 'Inc Collins';

Update Healthcare
Set Hospital = 'Colon Inc'
Where Hospital = 'Inc Colon';

Update Healthcare
Set Hospital = 'Combs Inc'
Where Hospital = 'Inc Combs';

Update Healthcare
Set Hospital = 'Conner Inc'
Where Hospital = 'Inc Conner';

Update Healthcare
Set Hospital = 'Contreras Inc'
Where Hospital = 'Inc Contreras';

Update Healthcare
Set Hospital = 'Cooke Inc'
Where Hospital = 'Inc Cooke';

Update Healthcare
Set Hospital = 'Cooley Inc'
Where Hospital = 'Inc Cooley';

Update Healthcare
Set Hospital = 'Cooper Inc'
Where Hospital = 'Inc Cooper';

Update Healthcare
Set Hospital = 'Copeland Inc'
Where Hospital = 'Inc Copeland';

Update Healthcare
Set Hospital = 'Cortez Inc'
Where Hospital = 'Inc Cortez';

Update Healthcare
Set Hospital = 'Cowan Inc'
Where Hospital = 'Inc Cowan';

Update Healthcare
Set Hospital = 'Cox Inc'
Where Hospital = 'Inc Cox';

Update Healthcare
Set Hospital = 'Craig Inc'
Where Hospital = 'Inc Craig';

Update Healthcare
Set Hospital = 'Cross Inc'
Where Hospital = 'Inc Cross';

Update Healthcare
Set Hospital = 'Cruz Inc'
Where Hospital = 'Inc Cruz';

Update Healthcare
Set Hospital = 'Cummings Inc'
Where Hospital = 'Inc Cummings';

Update Healthcare
Set Hospital = 'Cunningham Inc'
Where Hospital = 'Inc Cunningham';

Update Healthcare
Set Hospital = 'Curtis Inc'
Where Hospital = 'Inc Curtis';

Update Healthcare
Set Hospital = 'Dalton Inc'
Where Hospital = 'Inc Dalton';

Update Healthcare
Set Hospital = 'Daniel Inc'
Where Hospital = 'Inc Daniel';

Update Healthcare
Set Hospital = 'Daniels Inc'
Where Hospital = 'Inc Daniels';

Update Healthcare
Set Hospital = 'Daugherty Inc'
Where Hospital = 'Inc Daugherty';

Update Healthcare
Set Hospital = 'Davies Inc'
Where Hospital = 'Inc Davies';

Update Healthcare
Set Hospital = 'Davila Inc'
Where Hospital = 'Inc Davila';

Update Healthcare
Set Hospital = 'Davis Inc'
Where Hospital = 'Inc Davis';

Update Healthcare
Set Hospital = 'Dean Inc'
Where Hospital = 'Inc Dean';

Update Healthcare
Set Hospital = 'Deleon Inc'
Where Hospital = 'Inc Deleon';

Update Healthcare
Set Hospital = 'Delgado Inc'
Where Hospital = 'Inc Delgado';

Update Healthcare
Set Hospital = 'Diaz Inc'
Where Hospital = 'Inc Diaz';

Update Healthcare
Set Hospital = 'Dickson Inc'
Where Hospital = 'Inc Dickson';

Update Healthcare
Set Hospital = 'Dixon Inc'
Where Hospital = 'Inc Dixon';

Update Healthcare
Set Hospital = 'Dominguez Inc'
Where Hospital = 'Inc Dominguez';

Update Healthcare
Set Hospital = 'Dorsey Inc'
Where Hospital = 'Inc Dorsey';

Update Healthcare
Set Hospital = 'Douglas Inc'
Where Hospital = 'Inc Douglas';

Update Healthcare
Set Hospital = 'Drake Inc'
Where Hospital = 'Inc Drake';

Update Healthcare
Set Hospital = 'Duarte Inc'
Where Hospital = 'Inc Duarte';

Update Healthcare
Set Hospital = 'Duffy Inc'
Where Hospital = 'Inc Duffy';

Update Healthcare
Set Hospital = 'Dunn Inc'
Where Hospital = 'Inc Dunn';

Update Healthcare
Set Hospital = 'Duran Inc'
Where Hospital = 'Inc Duran';

Update Healthcare
Set Hospital = 'Dyer Inc'
Where Hospital = 'Inc Dyer';

Update Healthcare
Set Hospital = 'Edwards Inc'
Where Hospital = 'Inc Edwards';

Update Healthcare
Set Hospital = 'Elliott Inc'
Where Hospital = 'Inc Elliott';

Update Healthcare
Set Hospital = 'Ellis Inc'
Where Hospital = 'Inc Ellis';

Update Healthcare
Set Hospital = 'Escobar Inc'
Where Hospital = 'Inc Escobar';

Update Healthcare
Set Hospital = 'Esparza Inc'
Where Hospital = 'Inc Esparza';

Update Healthcare
Set Hospital = 'Espinoza Inc'
Where Hospital = 'Inc Espinoza';

Update Healthcare
Set Hospital = 'Evans Inc'
Where Hospital = 'Inc Evans';

Update Healthcare
Set Hospital = 'Everett Inc'
Where Hospital = 'Inc Everett';

Update Healthcare
Set Hospital = 'Ferguson Inc'
Where Hospital = 'Inc Ferguson';

Update Healthcare
Set Hospital = 'Fernandez Inc'
Where Hospital = 'Inc Fernandez';

Update Healthcare
Set Hospital = 'Ferrell Inc'
Where Hospital = 'Inc Ferrell';

Update Healthcare
Set Hospital = 'Fields Inc'
Where Hospital = 'Inc Fields';

Update Healthcare
Set Hospital = 'Finley Inc'
Where Hospital = 'Inc Finley';

Update Healthcare
Set Hospital = 'Fischer Inc'
Where Hospital = 'Inc Fischer';

Update Healthcare
Set Hospital = 'Fisher Inc'
Where Hospital = 'Inc Fisher';

Update Healthcare
Set Hospital = 'Fitzpatrick Inc'
Where Hospital = 'Inc Fitzpatrick';

Update Healthcare
Set Hospital = 'Flores Inc'
Where Hospital = 'Inc Flores';

Update Healthcare
Set Hospital = 'Floyd Inc'
Where Hospital = 'Inc Floyd';

Update Healthcare
Set Hospital = 'Ford Inc'
Where Hospital = 'Inc Ford';

Update Healthcare
Set Hospital = 'Foster Inc'
Where Hospital = 'Inc Foster';

Update Healthcare
Set Hospital = 'Fowler Inc'
Where Hospital = 'Inc Fowler';

Update Healthcare
Set Hospital = 'Fox Inc'
Where Hospital = 'Inc Fox';

Update Healthcare
Set Hospital = 'Franco Inc'
Where Hospital = 'Inc Franco';

Update Healthcare
Set Hospital = 'Frank Inc'
Where Hospital = 'Inc Frank';

Update Healthcare
Set Hospital = 'Frazier Inc'
Where Hospital = 'Inc Frazier';

Update Healthcare
Set Hospital = 'Freeman Inc'
Where Hospital = 'Inc Freeman';

Update Healthcare
Set Hospital = 'French Inc'
Where Hospital = 'Inc French';

Update Healthcare
Set Hospital = 'Fry Inc'
Where Hospital = 'Inc Fry';

Update Healthcare
Set Hospital = 'Garcia Inc'
Where Hospital = 'Inc Garcia';

Update Healthcare
Set Hospital = 'Gardner Inc'
Where Hospital = 'Inc Gardner';

Update Healthcare
Set Hospital = 'Garza Inc'
Where Hospital = 'Inc Garza';

Update Healthcare
Set Hospital = 'Gates Inc'
Where Hospital = 'Inc Gates';

Update Healthcare
Set Hospital = 'Gay Inc'
Where Hospital = 'Inc Gay';

Update Healthcare
Set Hospital = 'Gilbert Inc'
Where Hospital = 'Inc Gilbert';

Update Healthcare
Set Hospital = 'Giles Inc'
Where Hospital = 'Inc Giles';

Update Healthcare
Set Hospital = 'Gomez Inc'
Where Hospital = 'Inc Gomez';

Update Healthcare
Set Hospital = 'Gonzales Inc'
Where Hospital = 'Inc Gonzales';

Update Healthcare
Set Hospital = 'Gonzalez Inc'
Where Hospital = 'Inc Gonzalez';

Update Healthcare
Set Hospital = 'Gordon Inc'
Where Hospital = 'Inc Gordon';

Update Healthcare
Set Hospital = 'Graham Inc'
Where Hospital = 'Inc Graham';

Update Healthcare
Set Hospital = 'Graves Inc'
Where Hospital = 'Inc Graves';

Update Healthcare
Set Hospital = 'Gray Inc'
Where Hospital = 'Inc Gray';

Update Healthcare
Set Hospital = 'Green Inc'
Where Hospital = 'Inc Green';

Update Healthcare
Set Hospital = 'Griffin Inc'
Where Hospital = 'Inc Griffin';

Update Healthcare
Set Hospital = 'Gutierrez Inc'
Where Hospital = 'Inc Gutierrez';

Update Healthcare
Set Hospital = 'Hale Inc'
Where Hospital = 'Inc Hale';

Update Healthcare
Set Hospital = 'Hall Inc'
Where Hospital = 'Inc Hall';

Update Healthcare
Set Hospital = 'Hamilton Inc'
Where Hospital = 'Inc Hamilton';

Update Healthcare
Set Hospital = 'Hanson Inc'
Where Hospital = 'Inc Hanson';

Update Healthcare
Set Hospital = 'Hardy Inc'
Where Hospital = 'Inc Hardy';

Update Healthcare
Set Hospital = 'Harmon Inc'
Where Hospital = 'Inc Harmon';

Update Healthcare
Set Hospital = 'Harper Inc'
Where Hospital = 'Inc Harper';

Update Healthcare
Set Hospital = 'Harris Inc'
Where Hospital = 'Inc Harris';

Update Healthcare
Set Hospital = 'Harvey Inc'
Where Hospital = 'Inc Harvey';

Update Healthcare
Set Hospital = 'Hayes Inc'
Where Hospital = 'Inc Hayes';

Update Healthcare
Set Hospital = 'Henderson Inc'
Where Hospital = 'Inc Henderson';

Update Healthcare
Set Hospital = 'Hendricks Inc'
Where Hospital = 'Inc Hendricks';

Update Healthcare
Set Hospital = 'Henry Inc'
Where Hospital = 'Inc Henry';

Update Healthcare
Set Hospital = 'Hernandez Inc'
Where Hospital = 'Inc Hernandez';

Update Healthcare
Set Hospital = 'Herrera Inc'
Where Hospital = 'Inc Herrera';

Update Healthcare
Set Hospital = 'Herring Inc'
Where Hospital = 'Inc Herring';

Update Healthcare
Set Hospital = 'Hess Inc'
Where Hospital = 'Inc Hess';

Update Healthcare
Set Hospital = 'Hicks Inc'
Where Hospital = 'Inc Hicks';

Update Healthcare
Set Hospital = 'Hill Inc'
Where Hospital = 'Inc Hill';

Update Healthcare
Set Hospital = 'Hodges Inc'
Where Hospital = 'Inc Hodges';

Update Healthcare
Set Hospital = 'Hoffman Inc'
Where Hospital = 'Inc Hoffman';

Update Healthcare
Set Hospital = 'Holland Inc'
Where Hospital = 'Inc Holland';

Update Healthcare
Set Hospital = 'Holloway Inc'
Where Hospital = 'Inc Holloway';

Update Healthcare
Set Hospital = 'Holmes Inc'
Where Hospital = 'Inc Holmes';

Update Healthcare
Set Hospital = 'Hopkins Inc'
Where Hospital = 'Inc Hopkins';

Update Healthcare
Set Hospital = 'Horne Inc'
Where Hospital = 'Inc Horne';

Update Healthcare
Set Hospital = 'House Inc'
Where Hospital = 'Inc House';

Update Healthcare
Set Hospital = 'Howard Inc'
Where Hospital = 'Inc Howard';

Update Healthcare
Set Hospital = 'Hudson Inc'
Where Hospital = 'Inc Hudson';

Update Healthcare
Set Hospital = 'Huff Inc'
Where Hospital = 'Inc Huff';

Update Healthcare
Set Hospital = 'Hughes Inc'
Where Hospital = 'Inc Hughes';

Update Healthcare
Set Hospital = 'Hunt Inc'
Where Hospital = 'Inc Hunt';

Update Healthcare
Set Hospital = 'Hutchinson Inc'
Where Hospital = 'Inc Hutchinson';

Update Healthcare
Set Hospital = 'Jackson Inc'
Where Hospital = 'Inc Jackson';

Update Healthcare
Set Hospital = 'Jacobs Inc'
Where Hospital = 'Inc Jacobs';

Update Healthcare
Set Hospital = 'Jacobson Inc'
Where Hospital = 'Inc Jacobson';

Update Healthcare
Set Hospital = 'James Inc'
Where Hospital = 'Inc James';

Update Healthcare
Set Hospital = 'Jarvis Inc'
Where Hospital = 'Inc Jarvis';

Update Healthcare
Set Hospital = 'Jensen Inc'
Where Hospital = 'Inc Jensen';

Update Healthcare
Set Hospital = 'Johnson Inc'
Where Hospital = 'Inc Johnson';

Update Healthcare
Set Hospital = 'Johnston Inc'
Where Hospital = 'Inc Johnston';

Update Healthcare
Set Hospital = 'Jones Inc'
Where Hospital = 'Inc Jones';

Update Healthcare
Set Hospital = 'Jordan Inc'
Where Hospital = 'Inc Jordan';

Update Healthcare
Set Hospital = 'Joseph Inc'
Where Hospital = 'Inc Joseph';

Update Healthcare
Set Hospital = 'Juarez Inc'
Where Hospital = 'Inc Juarez';

Update Healthcare
Set Hospital = 'Kelly Inc'
Where Hospital = 'Inc Kelly';

Update Healthcare
Set Hospital = 'Kennedy Inc'
Where Hospital = 'Inc Kennedy';

Update Healthcare
Set Hospital = 'Key Inc'
Where Hospital = 'Inc Key';

Update Healthcare
Set Hospital = 'Khan Inc'
Where Hospital = 'Inc Khan';

Update Healthcare
Set Hospital = 'Kim Inc'
Where Hospital = 'Inc Kim';

Update Healthcare
Set Hospital = 'King Inc'
Where Hospital = 'Inc King';

Update Healthcare
Set Hospital = 'Kirk Inc'
Where Hospital = 'Inc Kirk';

Update Healthcare
Set Hospital = 'Kline Inc'
Where Hospital = 'Inc Kline';

Update Healthcare
Set Hospital = 'Knight Inc'
Where Hospital = 'Inc Knight';

Update Healthcare
Set Hospital = 'Koch Inc'
Where Hospital = 'Inc Koch';

Update Healthcare
Set Hospital = 'Kramer Inc'
Where Hospital = 'Inc Kramer';

Update Healthcare
Set Hospital = 'Lambert Inc'
Where Hospital = 'Inc Lambert';

Update Healthcare
Set Hospital = 'Landry Inc'
Where Hospital = 'Inc Landry';

Update Healthcare
Set Hospital = 'Lang Inc'
Where Hospital = 'Inc Lang';

Update Healthcare
Set Hospital = 'Lara Inc'
Where Hospital = 'Inc Lara';

Update Healthcare
Set Hospital = 'Larson Inc'
Where Hospital = 'Inc Larson';

Update Healthcare
Set Hospital = 'Leach Inc'
Where Hospital = 'Inc Leach';

Update Healthcare
Set Hospital = 'Leblanc Inc'
Where Hospital = 'Inc Leblanc';

Update Healthcare
Set Hospital = 'Lee Inc'
Where Hospital = 'Inc Lee';

Update Healthcare
Set Hospital = 'Leonard Inc'
Where Hospital = 'Inc Leonard';

Update Healthcare
Set Hospital = 'Lester Inc'
Where Hospital = 'Inc Lester';

Update Healthcare
Set Hospital = 'Levine Inc'
Where Hospital = 'Inc Levine';

Update Healthcare
Set Hospital = 'Levy Inc'
Where Hospital = 'Inc Levy';

Update Healthcare
Set Hospital = 'Lewis Inc'
Where Hospital = 'Inc Lewis';

Update Healthcare
Set Hospital = 'Liu Inc'
Where Hospital = 'Inc Liu';

Update Healthcare
Set Hospital = 'Logan Inc'
Where Hospital = 'Inc Logan';

Update Healthcare
Set Hospital = 'Long Inc'
Where Hospital = 'Inc Long';

Update Healthcare
Set Hospital = 'Lopez Inc'
Where Hospital = 'Inc Lopez';

Update Healthcare
Set Hospital = 'Love Inc'
Where Hospital = 'Inc Love';

Update Healthcare
Set Hospital = 'Lowe Inc'
Where Hospital = 'Inc Lowe';

Update Healthcare
Set Hospital = 'Lucero Inc'
Where Hospital = 'Inc Lucero';

Update Healthcare
Set Hospital = 'Luna Inc'
Where Hospital = 'Inc Luna';

Update Healthcare
Set Hospital = 'Lynch Inc'
Where Hospital = 'Inc Lynch';

Update Healthcare
Set Hospital = 'Lyons Inc'
Where Hospital = 'Inc Lyons';

Update Healthcare
Set Hospital = 'Macias Inc'
Where Hospital = 'Inc Macias';

Update Healthcare
Set Hospital = 'Mahoney Inc'
Where Hospital = 'Inc Mahoney';

Update Healthcare
Set Hospital = 'Maldonado Inc'
Where Hospital = 'Inc Maldonado';

Update Healthcare
Set Hospital = 'Manning Inc'
Where Hospital = 'Inc Manning';

Update Healthcare
Set Hospital = 'Marshall Inc'
Where Hospital = 'Inc Marshall';

Update Healthcare
Set Hospital = 'Martin Inc'
Where Hospital = 'Inc Martin';

Update Healthcare
Set Hospital = 'Martinez Inc'
Where Hospital = 'Inc Martinez';

Update Healthcare
Set Hospital = 'Mathis Inc'
Where Hospital = 'Inc Mathis';

Update Healthcare
Set Hospital = 'Matthews Inc'
Where Hospital = 'Inc Matthews';

Update Healthcare
Set Hospital = 'Mays Inc'
Where Hospital = 'Inc Mays';

Update Healthcare
Set Hospital = 'Mcbride Inc'
Where Hospital = 'Inc Mcbride';

Update Healthcare
Set Hospital = 'Mccann Inc'
Where Hospital = 'Inc Mccann';

Update Healthcare
Set Hospital = 'Mcconnell Inc'
Where Hospital = 'Inc Mcconnell';

Update Healthcare
Set Hospital = 'Mccoy Inc'
Where Hospital = 'Inc Mccoy';

Update Healthcare
Set Hospital = 'Mccullough Inc'
Where Hospital = 'Inc Mccullough';

Update Healthcare
Set Hospital = 'Mcdaniel Inc'
Where Hospital = 'Inc Mcdaniel';

Update Healthcare
Set Hospital = 'Mcdonald Inc'
Where Hospital = 'Inc Mcdonald';

Update Healthcare
Set Hospital = 'Mcgee Inc'
Where Hospital = 'Inc Mcgee';

Update Healthcare
Set Hospital = 'Mcintosh Inc'
Where Hospital = 'Inc Mcintosh';

Update Healthcare
Set Hospital = 'Mckee Inc'
Where Hospital = 'Inc Mckee';

Update Healthcare
Set Hospital = 'Mclaughlin Inc'
Where Hospital = 'Inc Mclaughlin';

Update Healthcare
Set Hospital = 'Mcmillan Inc'
Where Hospital = 'Inc Mcmillan';

Update Healthcare
Set Hospital = 'Mcneil Inc'
Where Hospital = 'Inc Mcneil';

Update Healthcare
Set Hospital = 'Meadows Inc'
Where Hospital = 'Inc Meadows';

Update Healthcare
Set Hospital = 'Medina Inc'
Where Hospital = 'Inc Medina';

Update Healthcare
Set Hospital = 'Mejia Inc'
Where Hospital = 'Inc Mejia';

Update Healthcare
Set Hospital = 'Mendoza Inc'
Where Hospital = 'Inc Mendoza';

Update Healthcare
Set Hospital = 'Mercer Inc'
Where Hospital = 'Inc Mercer';

Update Healthcare
Set Hospital = 'Meyer Inc'
Where Hospital = 'Inc Meyer';

Update Healthcare
Set Hospital = 'Meyers Inc'
Where Hospital = 'Inc Meyers';

Update Healthcare
Set Hospital = 'Miles Inc'
Where Hospital = 'Inc Miles';

Update Healthcare
Set Hospital = 'Miller Inc'
Where Hospital = 'Inc Miller';

Update Healthcare
Set Hospital = 'Mitchell Inc'
Where Hospital = 'Inc Mitchell';

Update Healthcare
Set Hospital = 'Monroe Inc'
Where Hospital = 'Inc Monroe';

Update Healthcare
Set Hospital = 'Montgomery Inc'
Where Hospital = 'Inc Montgomery';

Update Healthcare
Set Hospital = 'Moody Inc'
Where Hospital = 'Inc Moody';

Update Healthcare
Set Hospital = 'Moon Inc'
Where Hospital = 'Inc Moon';

Update Healthcare
Set Hospital = 'Mooney Inc'
Where Hospital = 'Inc Mooney';

Update Healthcare
Set Hospital = 'Moore Inc'
Where Hospital = 'Inc Moore';

Update Healthcare
Set Hospital = 'Mora Inc'
Where Hospital = 'Inc Mora';

Update Healthcare
Set Hospital = 'Morales Inc'
Where Hospital = 'Inc Morales';

Update Healthcare
Set Hospital = 'Moran Inc'
Where Hospital = 'Inc Moran';

Update Healthcare
Set Hospital = 'Morgan Inc'
Where Hospital = 'Inc Morgan';

Update Healthcare
Set Hospital = 'Morris Inc'
Where Hospital = 'Inc Morris';

Update Healthcare
Set Hospital = 'Morrow Inc'
Where Hospital = 'Inc Morrow';

Update Healthcare
Set Hospital = 'Moss Inc'
Where Hospital = 'Inc Moss';

Update Healthcare
Set Hospital = 'Mueller Inc'
Where Hospital = 'Inc Mueller';

Update Healthcare
Set Hospital = 'Mullen Inc'
Where Hospital = 'Inc Mullen';

Update Healthcare
Set Hospital = 'Murphy Inc'
Where Hospital = 'Inc Murphy';

Update Healthcare
Set Hospital = 'Myers Inc'
Where Hospital = 'Inc Myers';

Update Healthcare
Set Hospital = 'Neal Inc'
Where Hospital = 'Inc Neal';

Update Healthcare
Set Hospital = 'Nelson Inc'
Where Hospital = 'Inc Nelson';

Update Healthcare
Set Hospital = 'Newman Inc'
Where Hospital = 'Inc Newman';

Update Healthcare
Set Hospital = 'Newton Inc'
Where Hospital = 'Inc Newton';

Update Healthcare
Set Hospital = 'Nguyen Inc'
Where Hospital = 'Inc Nguyen';

Update Healthcare
Set Hospital = 'Nichols Inc'
Where Hospital = 'Inc Nichols';

Update Healthcare
Set Hospital = 'Nielsen Inc'
Where Hospital = 'Inc Nielsen';

Update Healthcare
Set Hospital = 'Nolan Inc'
Where Hospital = 'Inc Nolan';

Update Healthcare
Set Hospital = 'Norman Inc'
Where Hospital = 'Inc Norman';

Update Healthcare
Set Hospital = 'Norton Inc'
Where Hospital = 'Inc Norton';

Update Healthcare
Set Hospital = 'Nunez Inc'
Where Hospital = 'Inc Nunez';

Update Healthcare
Set Hospital = 'Obrien Inc'
Where Hospital = 'Inc Obrien';

Update Healthcare
Set Hospital = 'Ochoa Inc'
Where Hospital = 'Inc Ochoa';

Update Healthcare
Set Hospital = 'Oliver Inc'
Where Hospital = 'Inc Oliver';

Update Healthcare
Set Hospital = 'Olson Inc'
Where Hospital = 'Inc Olson';

Update Healthcare
Set Hospital = 'Ortega Inc'
Where Hospital = 'Inc Ortega';

Update Healthcare
Set Hospital = 'Ortiz Inc'
Where Hospital = 'Inc Ortiz';

Update Healthcare
Set Hospital = 'Owen Inc'
Where Hospital = 'Inc Owen';

Update Healthcare
Set Hospital = 'Owens Inc'
Where Hospital = 'Inc Owens';

Update Healthcare
Set Hospital = 'Pace Inc'
Where Hospital = 'Inc Pace';

Update Healthcare
Set Hospital = 'Pacheco Inc'
Where Hospital = 'Inc Pacheco';

Update Healthcare
Set Hospital = 'Padilla Inc'
Where Hospital = 'Inc Padilla';

Update Healthcare
Set Hospital = 'Palmer Inc'
Where Hospital = 'Inc Palmer';

Update Healthcare
Set Hospital = 'Park Inc'
Where Hospital = 'Inc Park';

Update Healthcare
Set Hospital = 'Parker Inc'
Where Hospital = 'Inc Parker';

Update Healthcare
Set Hospital = 'Parsons Inc'
Where Hospital = 'Inc Parsons';

Update Healthcare
Set Hospital = 'Patterson Inc'
Where Hospital = 'Inc Patterson';

Update Healthcare
Set Hospital = 'Paul Inc'
Where Hospital = 'Inc Paul';

Update Healthcare
Set Hospital = 'Payne Inc'
Where Hospital = 'Inc Payne';

Update Healthcare
Set Hospital = 'Pearson Inc'
Where Hospital = 'Inc Pearson';

Update Healthcare
Set Hospital = 'Peck Inc'
Where Hospital = 'Inc Peck';

Update Healthcare
Set Hospital = 'Perez Inc'
Where Hospital = 'Inc Perez';

Update Healthcare
Set Hospital = 'Perkins Inc'
Where Hospital = 'Inc Perkins';

Update Healthcare
Set Hospital = 'Perry Inc'
Where Hospital = 'Inc Perry';

Update Healthcare
Set Hospital = 'Peterson Inc'
Where Hospital = 'Inc Peterson';

Update Healthcare
Set Hospital = 'Phillips Inc'
Where Hospital = 'Inc Phillips';

Update Healthcare
Set Hospital = 'Pierce Inc'
Where Hospital = 'Inc Pierce';

Update Healthcare
Set Hospital = 'Pineda Inc'
Where Hospital = 'Inc Pineda';

Update Healthcare
Set Hospital = 'Pittman Inc'
Where Hospital = 'Inc Pittman';

Update Healthcare
Set Hospital = 'Pope Inc'
Where Hospital = 'Inc Pope';

Update Healthcare
Set Hospital = 'Porter Inc'
Where Hospital = 'Inc Porter';

Update Healthcare
Set Hospital = 'Potter Inc'
Where Hospital = 'Inc Potter';

Update Healthcare
Set Hospital = 'Potts Inc'
Where Hospital = 'Inc Potts';

Update Healthcare
Set Hospital = 'Powell Inc'
Where Hospital = 'Inc Powell';

Update Healthcare
Set Hospital = 'Powers Inc'
Where Hospital = 'Inc Powers';

Update Healthcare
Set Hospital = 'Price Inc'
Where Hospital = 'Inc Price';

Update Healthcare
Set Hospital = 'Pruitt Inc'
Where Hospital = 'Inc Pruitt';

Update Healthcare
Set Hospital = 'Pugh Inc'
Where Hospital = 'Inc Pugh';

Update Healthcare
Set Hospital = 'Ramirez Inc'
Where Hospital = 'Inc Ramirez';

Update Healthcare
Set Hospital = 'Ramos Inc'
Where Hospital = 'Inc Ramos';

Update Healthcare
Set Hospital = 'Ramsey Inc'
Where Hospital = 'Inc Ramsey';

Update Healthcare
Set Hospital = 'Rangel Inc'
Where Hospital = 'Inc Rangel';

Update Healthcare
Set Hospital = 'Rasmussen Inc'
Where Hospital = 'Inc Rasmussen';

Update Healthcare
Set Hospital = 'Ray Inc'
Where Hospital = 'Inc Ray';

Update Healthcare
Set Hospital = 'Reed Inc'
Where Hospital = 'Inc Reed';

Update Healthcare
Set Hospital = 'Reid Inc'
Where Hospital = 'Inc Reid';

Update Healthcare
Set Hospital = 'Reyes Inc'
Where Hospital = 'Inc Reyes';

Update Healthcare
Set Hospital = 'Rhodes Inc'
Where Hospital = 'Inc Rhodes';

Update Healthcare
Set Hospital = 'Richard Inc'
Where Hospital = 'Inc Richard';

Update Healthcare
Set Hospital = 'Richards Inc'
Where Hospital = 'Inc Richards';

Update Healthcare
Set Hospital = 'Riley Inc'
Where Hospital = 'Inc Riley';

Update Healthcare
Set Hospital = 'Rios Inc'
Where Hospital = 'Inc Rios';

Update Healthcare
Set Hospital = 'Rivas Inc'
Where Hospital = 'Inc Rivas';

Update Healthcare
Set Hospital = 'Rivera Inc'
Where Hospital = 'Inc Rivera';

Update Healthcare
Set Hospital = 'Roach Inc'
Where Hospital = 'Inc Roach';

Update Healthcare
Set Hospital = 'Robbins Inc'
Where Hospital = 'Inc Robbins';

Update Healthcare
Set Hospital = 'Roberts Inc'
Where Hospital = 'Inc Roberts';

Update Healthcare
Set Hospital = 'Robinson Inc'
Where Hospital = 'Inc Robinson';

Update Healthcare
Set Hospital = 'Rodriguez Inc'
Where Hospital = 'Inc Rodriguez';

Update Healthcare
Set Hospital = 'Rogers Inc'
Where Hospital = 'Inc Rogers';

Update Healthcare
Set Hospital = 'Rojas Inc'
Where Hospital = 'Inc Rojas';

Update Healthcare
Set Hospital = 'Romero Inc'
Where Hospital = 'Inc Romero';

Update Healthcare
Set Hospital = 'Rose Inc'
Where Hospital = 'Inc Rose';

Update Healthcare
Set Hospital = 'Ross Inc'
Where Hospital = 'Inc Ross';

Update Healthcare
Set Hospital = 'Rowland Inc'
Where Hospital = 'Inc Rowland';

Update Healthcare
Set Hospital = 'Roy Inc'
Where Hospital = 'Inc Roy';

Update Healthcare
Set Hospital = 'Ruiz Inc'
Where Hospital = 'Inc Ruiz';

Update Healthcare
Set Hospital = 'Russell Inc'
Where Hospital = 'Inc Russell';

Update Healthcare
Set Hospital = 'Russo Inc'
Where Hospital = 'Inc Russo';

Update Healthcare
Set Hospital = 'Salazar Inc'
Where Hospital = 'Inc Salazar';

Update Healthcare
Set Hospital = 'Salinas Inc'
Where Hospital = 'Inc Salinas';

Update Healthcare
Set Hospital = 'Sampson Inc'
Where Hospital = 'Inc Sampson';

Update Healthcare
Set Hospital = 'Sanchez Inc'
Where Hospital = 'Inc Sanchez';

Update Healthcare
Set Hospital = 'Sanders Inc'
Where Hospital = 'Inc Sanders';

Update Healthcare
Set Hospital = 'Sanford Inc'
Where Hospital = 'Inc Sanford';

Update Healthcare
Set Hospital = 'Santana Inc'
Where Hospital = 'Inc Santana';

Update Healthcare
Set Hospital = 'Santos Inc'
Where Hospital = 'Inc Santos';

Update Healthcare
Set Hospital = 'Saunders Inc'
Where Hospital = 'Inc Saunders';

Update Healthcare
Set Hospital = 'Sawyer Inc'
Where Hospital = 'Inc Sawyer';

Update Healthcare
Set Hospital = 'Schmidt Inc'
Where Hospital = 'Inc Schmidt';

Update Healthcare
Set Hospital = 'Schroeder Inc'
Where Hospital = 'Inc Schroeder';

Update Healthcare
Set Hospital = 'Scott Inc'
Where Hospital = 'Inc Scott';

Update Healthcare
Set Hospital = 'Serrano Inc'
Where Hospital = 'Inc Serrano';

Update Healthcare
Set Hospital = 'Shah Inc'
Where Hospital = 'Inc Shah';

Update Healthcare
Set Hospital = 'Shannon Inc'
Where Hospital = 'Inc Shannon';

Update Healthcare
Set Hospital = 'Shaw Inc'
Where Hospital = 'Inc Shaw';

Update Healthcare
Set Hospital = 'Shelton Inc'
Where Hospital = 'Inc Shelton';

Update Healthcare
Set Hospital = 'Sheppard Inc'
Where Hospital = 'Inc Sheppard';

Update Healthcare
Set Hospital = 'Shields Inc'
Where Hospital = 'Inc Shields';

Update Healthcare
Set Hospital = 'Short Inc'
Where Hospital = 'Inc Short';

Update Healthcare
Set Hospital = 'Silva Inc'
Where Hospital = 'Inc Silva';

Update Healthcare
Set Hospital = 'Simmons Inc'
Where Hospital = 'Inc Simmons';

Update Healthcare
Set Hospital = 'Simon Inc'
Where Hospital = 'Inc Simon';

Update Healthcare
Set Hospital = 'Simpson Inc'
Where Hospital = 'Inc Simpson';

Update Healthcare
Set Hospital = 'Sims Inc'
Where Hospital = 'Inc Sims';

Update Healthcare
Set Hospital = 'Singh Inc'
Where Hospital = 'Inc Singh';

Update Healthcare
Set Hospital = 'Skinner Inc'
Where Hospital = 'Inc Skinner';

Update Healthcare
Set Hospital = 'Smith Inc'
Where Hospital = 'Inc Smith';

Update Healthcare
Set Hospital = 'Soto Inc'
Where Hospital = 'Inc Soto';

Update Healthcare
Set Hospital = 'Spencer Inc'
Where Hospital = 'Inc Spencer';

Update Healthcare
Set Hospital = 'Stafford Inc'
Where Hospital = 'Inc Stafford';

Update Healthcare
Set Hospital = 'Stanley Inc'
Where Hospital = 'Inc Stanley';

Update Healthcare
Set Hospital = 'Stanton Inc'
Where Hospital = 'Inc Stanton';

Update Healthcare
Set Hospital = 'Stark Inc'
Where Hospital = 'Inc Stark';

Update Healthcare
Set Hospital = 'Steele Inc'
Where Hospital = 'Inc Steele';

Update Healthcare
Set Hospital = 'Stein Inc'
Where Hospital = 'Inc Stein';

Update Healthcare
Set Hospital = 'Stephens Inc'
Where Hospital = 'Inc Stephens';

Update Healthcare
Set Hospital = 'Stevens Inc'
Where Hospital = 'Inc Stevens';

Update Healthcare
Set Hospital = 'Stewart Inc'
Where Hospital = 'Inc Stewart';

Update Healthcare
Set Hospital = 'Stokes Inc'
Where Hospital = 'Inc Stokes';

Update Healthcare
Set Hospital = 'Sullivan Inc'
Where Hospital = 'Inc Sullivan';

Update Healthcare
Set Hospital = 'Sutton Inc'
Where Hospital = 'Inc Sutton';

Update Healthcare
Set Hospital = 'Swanson Inc'
Where Hospital = 'Inc Swanson';

Update Healthcare
Set Hospital = 'Tapia Inc'
Where Hospital = 'Inc Tapia';

Update Healthcare
Set Hospital = 'Tate Inc'
Where Hospital = 'Inc Tate';

Update Healthcare
Set Hospital = 'Taylor Inc'
Where Hospital = 'Inc Taylor';

Update Healthcare
Set Hospital = 'Thomas Inc'
Where Hospital = 'Inc Thomas';

Update Healthcare
Set Hospital = 'Thompson Inc'
Where Hospital = 'Inc Thompson';

Update Healthcare
Set Hospital = 'Thornton Inc'
Where Hospital = 'Inc Thornton';

Update Healthcare
Set Hospital = 'Todd Inc'
Where Hospital = 'Inc Todd';

Update Healthcare
Set Hospital = 'Torres Inc'
Where Hospital = 'Inc Torres';

Update Healthcare
Set Hospital = 'Travis Inc'
Where Hospital = 'Inc Travis';

Update Healthcare
Set Hospital = 'Trevino Inc'
Where Hospital = 'Inc Trevino';

Update Healthcare
Set Hospital = 'Trujillo Inc'
Where Hospital = 'Inc Trujillo';

Update Healthcare
Set Hospital = 'Turner Inc'
Where Hospital = 'Inc Turner';

Update Healthcare
Set Hospital = 'Tyler Inc'
Where Hospital = 'Inc Tyler';

Update Healthcare
Set Hospital = 'Valdez Inc'
Where Hospital = 'Inc Valdez';

Update Healthcare
Set Hospital = 'Valenzuela Inc'
Where Hospital = 'Inc Valenzuela';

Update Healthcare
Set Hospital = 'Vance Inc'
Where Hospital = 'Inc Vance';

Update Healthcare
Set Hospital = 'Vang Inc'
Where Hospital = 'Inc Vang';

Update Healthcare
Set Hospital = 'Vargas Inc'
Where Hospital = 'Inc Vargas';

Update Healthcare
Set Hospital = 'Vasquez Inc'
Where Hospital = 'Inc Vasquez';

Update Healthcare
Set Hospital = 'Vaughn Inc'
Where Hospital = 'Inc Vaughn';

Update Healthcare
Set Hospital = 'Velasquez Inc'
Where Hospital = 'Inc Velasquez';

Update Healthcare
Set Hospital = 'Velez Inc'
Where Hospital = 'Inc Velez';

Update Healthcare
Set Hospital = 'Villanueva Inc'
Where Hospital = 'Inc Villanueva';

Update Healthcare
Set Hospital = 'Villegas Inc'
Where Hospital = 'Inc Villegas';

Update Healthcare
Set Hospital = 'Vincent Inc'
Where Hospital = 'Inc Vincent';

Update Healthcare
Set Hospital = 'Walker Inc'
Where Hospital = 'Inc Walker';

Update Healthcare
Set Hospital = 'Wallace Inc'
Where Hospital = 'Inc Wallace';

Update Healthcare
Set Hospital = 'Walls Inc'
Where Hospital = 'Inc Walls';

Update Healthcare
Set Hospital = 'Walsh Inc'
Where Hospital = 'Inc Walsh';

Update Healthcare
Set Hospital = 'Walton Inc'
Where Hospital = 'Inc Walton';

Update Healthcare
Set Hospital = 'Ward Inc'
Where Hospital = 'Inc Ward';

Update Healthcare
Set Hospital = 'Warner Inc'
Where Hospital = 'Inc Warner';

Update Healthcare
Set Hospital = 'Warren Inc'
Where Hospital = 'Inc Warren';

Update Healthcare
Set Hospital = 'Washington Inc'
Where Hospital = 'Inc Washington';

Update Healthcare
Set Hospital = 'Waters Inc'
Where Hospital = 'Inc Waters';

Update Healthcare
Set Hospital = 'Watkins Inc'
Where Hospital = 'Inc Watkins';

Update Healthcare
Set Hospital = 'Watson Inc'
Where Hospital = 'Inc Watson';

Update Healthcare
Set Hospital = 'Watts Inc'
Where Hospital = 'Inc Watts';

Update Healthcare
Set Hospital = 'Webb Inc'
Where Hospital = 'Inc Webb';

Update Healthcare
Set Hospital = 'Weber Inc'
Where Hospital = 'Inc Weber';

Update Healthcare
Set Hospital = 'Welch Inc'
Where Hospital = 'Inc Welch';

Update Healthcare
Set Hospital = 'West Inc'
Where Hospital = 'Inc West';

Update Healthcare
Set Hospital = 'White Inc'
Where Hospital = 'Inc White';

Update Healthcare
Set Hospital = 'Wiley Inc'
Where Hospital = 'Inc Wiley';

Update Healthcare
Set Hospital = 'Wilkerson Inc'
Where Hospital = 'Inc Wilkerson';

Update Healthcare
Set Hospital = 'Wilkins Inc'
Where Hospital = 'Inc Wilkins';

Update Healthcare
Set Hospital = 'Wilkinson Inc'
Where Hospital = 'Inc Wilkinson';

Update Healthcare
Set Hospital = 'Williams Inc'
Where Hospital = 'Inc Williams';

Update Healthcare
Set Hospital = 'Williamson Inc'
Where Hospital = 'Inc Williamson';

Update Healthcare
Set Hospital = 'Willis Inc'
Where Hospital = 'Inc Willis';

Update Healthcare
Set Hospital = 'Wilson Inc'
Where Hospital = 'Inc Wilson';

Update Healthcare
Set Hospital = 'Wolfe Inc'
Where Hospital = 'Inc Wolfe';

Update Healthcare
Set Hospital = 'Wood Inc'
Where Hospital = 'Inc Wood';

Update Healthcare
Set Hospital = 'Woodard Inc'
Where Hospital = 'Inc Woodard';

Update Healthcare
Set Hospital = 'Woods Inc'
Where Hospital = 'Inc Woods';

Update Healthcare
Set Hospital = 'Wright Inc'
Where Hospital = 'Inc Wright';

Update Healthcare
Set Hospital = 'Wyatt Inc'
Where Hospital = 'Inc Wyatt';

Update Healthcare
Set Hospital = 'Yang Inc'
Where Hospital = 'Inc Yang';

Update Healthcare
Set Hospital = 'Young Inc'
Where Hospital = 'Inc Young';

Update Healthcare
Set Hospital = 'Yu Inc'
Where Hospital = 'Inc Yu';

Update Healthcare
Set Hospital = 'Zavala Inc'
Where Hospital = 'Inc Zavala';

Update Healthcare
Set Hospital = 'Adams PLC'
Where Hospital = 'PLC Adams';

Update Healthcare
Set Hospital = 'Aguilar PLC'
Where Hospital = 'PLC Aguilar';

Update Healthcare
Set Hospital = 'Aguirre PLC'
Where Hospital = 'PLC Aguirre';

Update Healthcare
Set Hospital = 'Alexander PLC'
Where Hospital = 'PLC Alexander';

Update Healthcare
Set Hospital = 'Ali PLC'
Where Hospital = 'PLC Ali';

Update Healthcare
Set Hospital = 'Allen PLC'
Where Hospital = 'PLC Allen';

Update Healthcare
Set Hospital = 'Allison PLC'
Where Hospital = 'PLC Allison';

Update Healthcare
Set Hospital = 'Alvarez PLC'
Where Hospital = 'PLC Alvarez';

Update Healthcare
Set Hospital = 'Andersen PLC'
Where Hospital = 'PLC Andersen';

Update Healthcare
Set Hospital = 'Anderson PLC'
Where Hospital = 'PLC Anderson';

Update Healthcare
Set Hospital = 'Andrews PLC'
Where Hospital = 'PLC Andrews';

Update Healthcare
Set Hospital = 'Arellano PLC'
Where Hospital = 'PLC Arellano';

Update Healthcare
Set Hospital = 'Armstrong PLC'
Where Hospital = 'PLC Armstrong';

Update Healthcare
Set Hospital = 'Austin PLC'
Where Hospital = 'PLC Austin';

Update Healthcare
Set Hospital = 'Avery PLC'
Where Hospital = 'PLC Avery';

Update Healthcare
Set Hospital = 'Avila PLC'
Where Hospital = 'PLC Avila';

Update Healthcare
Set Hospital = 'Ayala PLC'
Where Hospital = 'PLC Ayala';

Update Healthcare
Set Hospital = 'Ayers PLC'
Where Hospital = 'PLC Ayers';

Update Healthcare
Set Hospital = 'Bailey PLC'
Where Hospital = 'PLC Bailey';

Update Healthcare
Set Hospital = 'Baker PLC'
Where Hospital = 'PLC Baker';

Update Healthcare
Set Hospital = 'Ball PLC'
Where Hospital = 'PLC Ball';

Update Healthcare
Set Hospital = 'Banks PLC'
Where Hospital = 'PLC Banks';

Update Healthcare
Set Hospital = 'Barker PLC'
Where Hospital = 'PLC Barker';

Update Healthcare
Set Hospital = 'Barnes PLC'
Where Hospital = 'PLC Barnes';

Update Healthcare
Set Hospital = 'Barnett PLC'
Where Hospital = 'PLC Barnett';

Update Healthcare
Set Hospital = 'Barr PLC'
Where Hospital = 'PLC Barr';

Update Healthcare
Set Hospital = 'Bartlett PLC'
Where Hospital = 'PLC Bartlett';

Update Healthcare
Set Hospital = 'Baxter PLC'
Where Hospital = 'PLC Baxter';

Update Healthcare
Set Hospital = 'Bean PLC'
Where Hospital = 'PLC Bean';

Update Healthcare
Set Hospital = 'Beasley PLC'
Where Hospital = 'PLC Beasley';

Update Healthcare
Set Hospital = 'Beck PLC'
Where Hospital = 'PLC Beck';

Update Healthcare
Set Hospital = 'Bell PLC'
Where Hospital = 'PLC Bell';

Update Healthcare
Set Hospital = 'Bernard PLC'
Where Hospital = 'PLC Bernard';

Update Healthcare
Set Hospital = 'Berry PLC'
Where Hospital = 'PLC Berry';

Update Healthcare
Set Hospital = 'Bishop PLC'
Where Hospital = 'PLC Bishop';

Update Healthcare
Set Hospital = 'Black PLC'
Where Hospital = 'PLC Black';

Update Healthcare
Set Hospital = 'Blackburn PLC'
Where Hospital = 'PLC Blackburn';

Update Healthcare
Set Hospital = 'Blair PLC'
Where Hospital = 'PLC Blair';

Update Healthcare
Set Hospital = 'Bond PLC'
Where Hospital = 'PLC Bond';

Update Healthcare
Set Hospital = 'Booker PLC'
Where Hospital = 'PLC Booker';

Update Healthcare
Set Hospital = 'Boone PLC'
Where Hospital = 'PLC Boone';

Update Healthcare
Set Hospital = 'Booth PLC'
Where Hospital = 'PLC Booth';

Update Healthcare
Set Hospital = 'Bowen PLC'
Where Hospital = 'PLC Bowen';

Update Healthcare
Set Hospital = 'Bowman PLC'
Where Hospital = 'PLC Bowman';

Update Healthcare
Set Hospital = 'Boyd PLC'
Where Hospital = 'PLC Boyd';

Update Healthcare
Set Hospital = 'Boyer PLC'
Where Hospital = 'PLC Boyer';

Update Healthcare
Set Hospital = 'Bradley PLC'
Where Hospital = 'PLC Bradley';

Update Healthcare
Set Hospital = 'Brewer PLC'
Where Hospital = 'PLC Brewer';

Update Healthcare
Set Hospital = 'Briggs PLC'
Where Hospital = 'PLC Briggs';

Update Healthcare
Set Hospital = 'Brock PLC'
Where Hospital = 'PLC Brock';

Update Healthcare
Set Hospital = 'Brooks PLC'
Where Hospital = 'PLC Brooks';

Update Healthcare
Set Hospital = 'Brown PLC'
Where Hospital = 'PLC Brown';

Update Healthcare
Set Hospital = 'Browning PLC'
Where Hospital = 'PLC Browning';

Update Healthcare
Set Hospital = 'Bryant PLC'
Where Hospital = 'PLC Bryant';

Update Healthcare
Set Hospital = 'Buck PLC'
Where Hospital = 'PLC Buck';

Update Healthcare
Set Hospital = 'Burke PLC'
Where Hospital = 'PLC Burke';

Update Healthcare
Set Hospital = 'Burns PLC'
Where Hospital = 'PLC Burns';

Update Healthcare
Set Hospital = 'Bush PLC'
Where Hospital = 'PLC Bush';

Update Healthcare
Set Hospital = 'Butler PLC'
Where Hospital = 'PLC Butler';

Update Healthcare
Set Hospital = 'Cain PLC'
Where Hospital = 'PLC Cain';

Update Healthcare
Set Hospital = 'Calhoun PLC'
Where Hospital = 'PLC Calhoun';

Update Healthcare
Set Hospital = 'Campbell PLC'
Where Hospital = 'PLC Campbell';

Update Healthcare
Set Hospital = 'Campos PLC'
Where Hospital = 'PLC Campos';

Update Healthcare
Set Hospital = 'Carey PLC'
Where Hospital = 'PLC Carey';

Update Healthcare
Set Hospital = 'Carr PLC'
Where Hospital = 'PLC Carr';

Update Healthcare
Set Hospital = 'Carrillo PLC'
Where Hospital = 'PLC Carrillo';

Update Healthcare
Set Hospital = 'Carroll PLC'
Where Hospital = 'PLC Carroll';

Update Healthcare
Set Hospital = 'Carson PLC'
Where Hospital = 'PLC Carson';

Update Healthcare
Set Hospital = 'Carter PLC'
Where Hospital = 'PLC Carter';

Update Healthcare
Set Hospital = 'Castaneda PLC'
Where Hospital = 'PLC Castaneda';

Update Healthcare
Set Hospital = 'Chapman PLC'
Where Hospital = 'PLC Chapman';

Update Healthcare
Set Hospital = 'Charles PLC'
Where Hospital = 'PLC Charles';

Update Healthcare
Set Hospital = 'Chavez PLC'
Where Hospital = 'PLC Chavez';

Update Healthcare
Set Hospital = 'Cherry PLC'
Where Hospital = 'PLC Cherry';

Update Healthcare
Set Hospital = 'Christian PLC'
Where Hospital = 'PLC Christian';

Update Healthcare
Set Hospital = 'Clarke PLC'
Where Hospital = 'PLC Clarke';

Update Healthcare
Set Hospital = 'Cline PLC'
Where Hospital = 'PLC Cline';

Update Healthcare
Set Hospital = 'Cohen PLC'
Where Hospital = 'PLC Cohen';

Update Healthcare
Set Hospital = 'Coleman PLC'
Where Hospital = 'PLC Coleman';

Update Healthcare
Set Hospital = 'Collins PLC'
Where Hospital = 'PLC Collins';

Update Healthcare
Set Hospital = 'Combs PLC'
Where Hospital = 'PLC Combs';

Update Healthcare
Set Hospital = 'Conner PLC'
Where Hospital = 'PLC Conner';

Update Healthcare
Set Hospital = 'Conrad PLC'
Where Hospital = 'PLC Conrad';

Update Healthcare
Set Hospital = 'Conway PLC'
Where Hospital = 'PLC Conway';

Update Healthcare
Set Hospital = 'Cook PLC'
Where Hospital = 'PLC Cook';

Update Healthcare
Set Hospital = 'Cooper PLC'
Where Hospital = 'PLC Cooper';

Update Healthcare
Set Hospital = 'Cox PLC'
Where Hospital = 'PLC Cox';

Update Healthcare
Set Hospital = 'Crawford PLC'
Where Hospital = 'PLC Crawford';

Update Healthcare
Set Hospital = 'Cruz PLC'
Where Hospital = 'PLC Cruz';

Update Healthcare
Set Hospital = 'Cummings PLC'
Where Hospital = 'PLC Cummings';

Update Healthcare
Set Hospital = 'Curtis PLC'
Where Hospital = 'PLC Curtis';

Update Healthcare
Set Hospital = 'Daniel PLC'
Where Hospital = 'PLC Daniel';

Update Healthcare
Set Hospital = 'Daugherty PLC'
Where Hospital = 'PLC Daugherty';

Update Healthcare
Set Hospital = 'Davidson PLC'
Where Hospital = 'PLC Davidson';

Update Healthcare
Set Hospital = 'Davis PLC'
Where Hospital = 'PLC Davis';

Update Healthcare
Set Hospital = 'Dean PLC'
Where Hospital = 'PLC Dean';

Update Healthcare
Set Hospital = 'Deleon PLC'
Where Hospital = 'PLC Deleon';

Update Healthcare
Set Hospital = 'Delgado PLC'
Where Hospital = 'PLC Delgado';

Update Healthcare
Set Hospital = 'Dennis PLC'
Where Hospital = 'PLC Dennis';

Update Healthcare
Set Hospital = 'Diaz PLC'
Where Hospital = 'PLC Diaz';

Update Healthcare
Set Hospital = 'Dickerson PLC'
Where Hospital = 'PLC Dickerson';

Update Healthcare
Set Hospital = 'Dillon PLC'
Where Hospital = 'PLC Dillon';

Update Healthcare
Set Hospital = 'Dixon PLC'
Where Hospital = 'PLC Dixon';

Update Healthcare
Set Hospital = 'Dominguez PLC'
Where Hospital = 'PLC Dominguez';

Update Healthcare
Set Hospital = 'Dorsey PLC'
Where Hospital = 'PLC Dorsey';

Update Healthcare
Set Hospital = 'Dougherty PLC'
Where Hospital = 'PLC Dougherty';

Update Healthcare
Set Hospital = 'Doyle PLC'
Where Hospital = 'PLC Doyle';

Update Healthcare
Set Hospital = 'Drake PLC'
Where Hospital = 'PLC Drake';

Update Healthcare
Set Hospital = 'Duncan PLC'
Where Hospital = 'PLC Duncan';

Update Healthcare
Set Hospital = 'Dunn PLC'
Where Hospital = 'PLC Dunn';

Update Healthcare
Set Hospital = 'Duran PLC'
Where Hospital = 'PLC Duran';

Update Healthcare
Set Hospital = 'Edwards PLC'
Where Hospital = 'PLC Edwards';

Update Healthcare
Set Hospital = 'Elliott PLC'
Where Hospital = 'PLC Elliott';

Update Healthcare
Set Hospital = 'Ellis PLC'
Where Hospital = 'PLC Ellis';

Update Healthcare
Set Hospital = 'Erickson PLC'
Where Hospital = 'PLC Erickson';

Update Healthcare
Set Hospital = 'Espinoza PLC'
Where Hospital = 'PLC Espinoza';

Update Healthcare
Set Hospital = 'Estrada PLC'
Where Hospital = 'PLC Estrada';

Update Healthcare
Set Hospital = 'Evans PLC'
Where Hospital = 'PLC Evans';

Update Healthcare
Set Hospital = 'Farrell PLC'
Where Hospital = 'PLC Farrell';

Update Healthcare
Set Hospital = 'Fernandez PLC'
Where Hospital = 'PLC Fernandez';

Update Healthcare
Set Hospital = 'Ferrell PLC'
Where Hospital = 'PLC Ferrell';

Update Healthcare
Set Hospital = 'Figueroa PLC'
Where Hospital = 'PLC Figueroa';

Update Healthcare
Set Hospital = 'Fischer PLC'
Where Hospital = 'PLC Fischer';

Update Healthcare
Set Hospital = 'Fisher PLC'
Where Hospital = 'PLC Fisher';

Update Healthcare
Set Hospital = 'Fitzpatrick PLC'
Where Hospital = 'PLC Fitzpatrick';

Update Healthcare
Set Hospital = 'Fleming PLC'
Where Hospital = 'PLC Fleming';

Update Healthcare
Set Hospital = 'Flores PLC'
Where Hospital = 'PLC Flores';

Update Healthcare
Set Hospital = 'Flowers PLC'
Where Hospital = 'PLC Flowers';

Update Healthcare
Set Hospital = 'Floyd PLC'
Where Hospital = 'PLC Floyd';

Update Healthcare
Set Hospital = 'Ford PLC'
Where Hospital = 'PLC Ford';

Update Healthcare
Set Hospital = 'Foster PLC'
Where Hospital = 'PLC Foster';

Update Healthcare
Set Hospital = 'Fox PLC'
Where Hospital = 'PLC Fox';

Update Healthcare
Set Hospital = 'Franco PLC'
Where Hospital = 'PLC Franco';

Update Healthcare
Set Hospital = 'Frazier PLC'
Where Hospital = 'PLC Frazier';

Update Healthcare
Set Hospital = 'Freeman PLC'
Where Hospital = 'PLC Freeman';

Update Healthcare
Set Hospital = 'French PLC'
Where Hospital = 'PLC French';

Update Healthcare
Set Hospital = 'Fritz PLC'
Where Hospital = 'PLC Fritz';

Update Healthcare
Set Hospital = 'Fry PLC'
Where Hospital = 'PLC Fry';

Update Healthcare
Set Hospital = 'Gallagher PLC'
Where Hospital = 'PLC Gallagher';

Update Healthcare
Set Hospital = 'Gallegos PLC'
Where Hospital = 'PLC Gallegos';

Update Healthcare
Set Hospital = 'Garcia PLC'
Where Hospital = 'PLC Garcia';

Update Healthcare
Set Hospital = 'Gardner PLC'
Where Hospital = 'PLC Gardner';

Update Healthcare
Set Hospital = 'Garner PLC'
Where Hospital = 'PLC Garner';

Update Healthcare
Set Hospital = 'Garza PLC'
Where Hospital = 'PLC Garza';

Update Healthcare
Set Hospital = 'Gates PLC'
Where Hospital = 'PLC Gates';

Update Healthcare
Set Hospital = 'Gibson PLC'
Where Hospital = 'PLC Gibson';

Update Healthcare
Set Hospital = 'Gilbert PLC'
Where Hospital = 'PLC Gilbert';

Update Healthcare
Set Hospital = 'Gill PLC'
Where Hospital = 'PLC Gill';

Update Healthcare
Set Hospital = 'Gilmore PLC'
Where Hospital = 'PLC Gilmore';

Update Healthcare
Set Hospital = 'Glass PLC'
Where Hospital = 'PLC Glass';

Update Healthcare
Set Hospital = 'Glover PLC'
Where Hospital = 'PLC Glover';

Update Healthcare
Set Hospital = 'Gomez PLC'
Where Hospital = 'PLC Gomez';

Update Healthcare
Set Hospital = 'Gonzales PLC'
Where Hospital = 'PLC Gonzales';

Update Healthcare
Set Hospital = 'Gonzalez PLC'
Where Hospital = 'PLC Gonzalez';

Update Healthcare
Set Hospital = 'Goodman PLC'
Where Hospital = 'PLC Goodman';

Update Healthcare
Set Hospital = 'Goodwin PLC'
Where Hospital = 'PLC Goodwin';

Update Healthcare
Set Hospital = 'Gordon PLC'
Where Hospital = 'PLC Gordon';

Update Healthcare
Set Hospital = 'Grant PLC'
Where Hospital = 'PLC Grant';

Update Healthcare
Set Hospital = 'Graves PLC'
Where Hospital = 'PLC Graves';

Update Healthcare
Set Hospital = 'Gray PLC'
Where Hospital = 'PLC Gray';

Update Healthcare
Set Hospital = 'Green PLC'
Where Hospital = 'PLC Green';

Update Healthcare
Set Hospital = 'Greene PLC'
Where Hospital = 'PLC Greene';

Update Healthcare
Set Hospital = 'Griffin PLC'
Where Hospital = 'PLC Griffin';

Update Healthcare
Set Hospital = 'Grimes PLC'
Where Hospital = 'PLC Grimes';

Update Healthcare
Set Hospital = 'Guerra PLC'
Where Hospital = 'PLC Guerra';

Update Healthcare
Set Hospital = 'Guerrero PLC'
Where Hospital = 'PLC Guerrero';

Update Healthcare
Set Hospital = 'Gutierrez PLC'
Where Hospital = 'PLC Gutierrez';

Update Healthcare
Set Hospital = 'Hahn PLC'
Where Hospital = 'PLC Hahn';

Update Healthcare
Set Hospital = 'Hale PLC'
Where Hospital = 'PLC Hale';

Update Healthcare
Set Hospital = 'Hall PLC'
Where Hospital = 'PLC Hall';

Update Healthcare
Set Hospital = 'Hamilton PLC'
Where Hospital = 'PLC Hamilton';

Update Healthcare
Set Hospital = 'Hampton PLC'
Where Hospital = 'PLC Hampton';

Update Healthcare
Set Hospital = 'Hancock PLC'
Where Hospital = 'PLC Hancock';

Update Healthcare
Set Hospital = 'Haney PLC'
Where Hospital = 'PLC Haney';

Update Healthcare
Set Hospital = 'Hanna PLC'
Where Hospital = 'PLC Hanna';

Update Healthcare
Set Hospital = 'Hanson PLC'
Where Hospital = 'PLC Hanson';

Update Healthcare
Set Hospital = 'Hardin PLC'
Where Hospital = 'PLC Hardin';

Update Healthcare
Set Hospital = 'Hardy PLC'
Where Hospital = 'PLC Hardy';

Update Healthcare
Set Hospital = 'Harper PLC'
Where Hospital = 'PLC Harper';

Update Healthcare
Set Hospital = 'Harrell PLC'
Where Hospital = 'PLC Harrell';

Update Healthcare
Set Hospital = 'Harris PLC'
Where Hospital = 'PLC Harris';

Update Healthcare
Set Hospital = 'Harrison PLC'
Where Hospital = 'PLC Harrison';

Update Healthcare
Set Hospital = 'Hart PLC'
Where Hospital = 'PLC Hart';

Update Healthcare
Set Hospital = 'Hawkins PLC'
Where Hospital = 'PLC Hawkins';

Update Healthcare
Set Hospital = 'Hayes PLC'
Where Hospital = 'PLC Hayes';

Update Healthcare
Set Hospital = 'Haynes PLC'
Where Hospital = 'PLC Haynes';

Update Healthcare
Set Hospital = 'Henderson PLC'
Where Hospital = 'PLC Henderson';

Update Healthcare
Set Hospital = 'Hensley PLC'
Where Hospital = 'PLC Hensley';

Update Healthcare
Set Hospital = 'Herman PLC'
Where Hospital = 'PLC Herman';

Update Healthcare
Set Hospital = 'Hernandez PLC'
Where Hospital = 'PLC Hernandez';

Update Healthcare
Set Hospital = 'Hicks PLC'
Where Hospital = 'PLC Hicks';

Update Healthcare
Set Hospital = 'Hill PLC'
Where Hospital = 'PLC Hill';

Update Healthcare
Set Hospital = 'Hodge PLC'
Where Hospital = 'PLC Hodge';

Update Healthcare
Set Hospital = 'Hodges PLC'
Where Hospital = 'PLC Hodges';

Update Healthcare
Set Hospital = 'Holmes PLC'
Where Hospital = 'PLC Holmes';

Update Healthcare
Set Hospital = 'Holt PLC'
Where Hospital = 'PLC Holt';

Update Healthcare
Set Hospital = 'Hoover PLC'
Where Hospital = 'PLC Hoover';

Update Healthcare
Set Hospital = 'Howard PLC'
Where Hospital = 'PLC Howard';

Update Healthcare
Set Hospital = 'Howe PLC'
Where Hospital = 'PLC Howe';

Update Healthcare
Set Hospital = 'Howell PLC'
Where Hospital = 'PLC Howell';

Update Healthcare
Set Hospital = 'Huang PLC'
Where Hospital = 'PLC Huang';

Update Healthcare
Set Hospital = 'Hudson PLC'
Where Hospital = 'PLC Hudson';

Update Healthcare
Set Hospital = 'Huff PLC'
Where Hospital = 'PLC Huff';

Update Healthcare
Set Hospital = 'Hughes PLC'
Where Hospital = 'PLC Hughes';

Update Healthcare
Set Hospital = 'Hull PLC'
Where Hospital = 'PLC Hull';

Update Healthcare
Set Hospital = 'Hunt PLC'
Where Hospital = 'PLC Hunt';

Update Healthcare
Set Hospital = 'Hunter PLC'
Where Hospital = 'PLC Hunter';

Update Healthcare
Set Hospital = 'Hurley PLC'
Where Hospital = 'PLC Hurley';

Update Healthcare
Set Hospital = 'Jackson PLC'
Where Hospital = 'PLC Jackson';

Update Healthcare
Set Hospital = 'Jacobs PLC'
Where Hospital = 'PLC Jacobs';

Update Healthcare
Set Hospital = 'James PLC'
Where Hospital = 'PLC James';

Update Healthcare
Set Hospital = 'Jarvis PLC'
Where Hospital = 'PLC Jarvis';

Update Healthcare
Set Hospital = 'Jefferson PLC'
Where Hospital = 'PLC Jefferson';

Update Healthcare
Set Hospital = 'Jenkins PLC'
Where Hospital = 'PLC Jenkins';

Update Healthcare
Set Hospital = 'Jennings PLC'
Where Hospital = 'PLC Jennings';

Update Healthcare
Set Hospital = 'Jensen PLC'
Where Hospital = 'PLC Jensen';

Update Healthcare
Set Hospital = 'Jimenez PLC'
Where Hospital = 'PLC Jimenez';

Update Healthcare
Set Hospital = 'Johns PLC'
Where Hospital = 'PLC Johns';

Update Healthcare
Set Hospital = 'Johnson PLC'
Where Hospital = 'PLC Johnson';

Update Healthcare
Set Hospital = 'Jones PLC'
Where Hospital = 'PLC Jones';

Update Healthcare
Set Hospital = 'Jordan PLC'
Where Hospital = 'PLC Jordan';

Update Healthcare
Set Hospital = 'Joseph PLC'
Where Hospital = 'PLC Joseph';

Update Healthcare
Set Hospital = 'Juarez PLC'
Where Hospital = 'PLC Juarez';

Update Healthcare
Set Hospital = 'Keller PLC'
Where Hospital = 'PLC Keller';

Update Healthcare
Set Hospital = 'Kelly PLC'
Where Hospital = 'PLC Kelly';

Update Healthcare
Set Hospital = 'Key PLC'
Where Hospital = 'PLC Key';

Update Healthcare
Set Hospital = 'Kim PLC'
Where Hospital = 'PLC Kim';

Update Healthcare
Set Hospital = 'King PLC'
Where Hospital = 'PLC King';

Update Healthcare
Set Hospital = 'Kirby PLC'
Where Hospital = 'PLC Kirby';

Update Healthcare
Set Hospital = 'Klein PLC'
Where Hospital = 'PLC Klein';

Update Healthcare
Set Hospital = 'Kline PLC'
Where Hospital = 'PLC Kline';

Update Healthcare
Set Hospital = 'Knight PLC'
Where Hospital = 'PLC Knight';

Update Healthcare
Set Hospital = 'Kramer PLC'
Where Hospital = 'PLC Kramer';

Update Healthcare
Set Hospital = 'Landry PLC'
Where Hospital = 'PLC Landry';

Update Healthcare
Set Hospital = 'Lane PLC'
Where Hospital = 'PLC Lane';

Update Healthcare
Set Hospital = 'Larsen PLC'
Where Hospital = 'PLC Larsen';

Update Healthcare
Set Hospital = 'Larson PLC'
Where Hospital = 'PLC Larson';

Update Healthcare
Set Hospital = 'Lawson PLC'
Where Hospital = 'PLC Lawson';

Update Healthcare
Set Hospital = 'Le PLC'
Where Hospital = 'PLC Le';

Update Healthcare
Set Hospital = 'Leach PLC'
Where Hospital = 'PLC Leach';

Update Healthcare
Set Hospital = 'Leblanc PLC'
Where Hospital = 'PLC Leblanc';

Update Healthcare
Set Hospital = 'Lee PLC'
Where Hospital = 'PLC Lee';

Update Healthcare
Set Hospital = 'Lewis PLC'
Where Hospital = 'PLC Lewis';

Update Healthcare
Set Hospital = 'Lindsey PLC'
Where Hospital = 'PLC Lindsey';

Update Healthcare
Set Hospital = 'Little PLC'
Where Hospital = 'PLC Little';

Update Healthcare
Set Hospital = 'Livingston PLC'
Where Hospital = 'PLC Livingston';

Update Healthcare
Set Hospital = 'Logan PLC'
Where Hospital = 'PLC Logan';

Update Healthcare
Set Hospital = 'Lopez PLC'
Where Hospital = 'PLC Lopez';

Update Healthcare
Set Hospital = 'Love PLC'
Where Hospital = 'PLC Love';

Update Healthcare
Set Hospital = 'Lowe PLC'
Where Hospital = 'PLC Lowe';

Update Healthcare
Set Hospital = 'Lowery PLC'
Where Hospital = 'PLC Lowery';

Update Healthcare
Set Hospital = 'Lucero PLC'
Where Hospital = 'PLC Lucero';

Update Healthcare
Set Hospital = 'Luna PLC'
Where Hospital = 'PLC Luna';

Update Healthcare
Set Hospital = 'Lyons PLC'
Where Hospital = 'PLC Lyons';

Update Healthcare
Set Hospital = 'Macdonald PLC'
Where Hospital = 'PLC Macdonald';

Update Healthcare
Set Hospital = 'Mack PLC'
Where Hospital = 'PLC Mack';

Update Healthcare
Set Hospital = 'Mahoney PLC'
Where Hospital = 'PLC Mahoney';

Update Healthcare
Set Hospital = 'Maldonado PLC'
Where Hospital = 'PLC Maldonado';

Update Healthcare
Set Hospital = 'Marquez PLC'
Where Hospital = 'PLC Marquez';

Update Healthcare
Set Hospital = 'Marsh PLC'
Where Hospital = 'PLC Marsh';

Update Healthcare
Set Hospital = 'Marshall PLC'
Where Hospital = 'PLC Marshall';

Update Healthcare
Set Hospital = 'Martin PLC'
Where Hospital = 'PLC Martin';

Update Healthcare
Set Hospital = 'Martinez PLC'
Where Hospital = 'PLC Martinez';

Update Healthcare
Set Hospital = 'Mason PLC'
Where Hospital = 'PLC Mason';

Update Healthcare
Set Hospital = 'Mathis PLC'
Where Hospital = 'PLC Mathis';

Update Healthcare
Set Hospital = 'Maxwell PLC'
Where Hospital = 'PLC Maxwell';

Update Healthcare
Set Hospital = 'Mayo PLC'
Where Hospital = 'PLC Mayo';

Update Healthcare
Set Hospital = 'Mcbride PLC'
Where Hospital = 'PLC Mcbride';

Update Healthcare
Set Hospital = 'Mccall PLC'
Where Hospital = 'PLC Mccall';

Update Healthcare
Set Hospital = 'Mccoy PLC'
Where Hospital = 'PLC Mccoy';

Update Healthcare
Set Hospital = 'Mccullough PLC'
Where Hospital = 'PLC Mccullough';

Update Healthcare
Set Hospital = 'Mcfarland PLC'
Where Hospital = 'PLC Mcfarland';

Update Healthcare
Set Hospital = 'Mcgee PLC'
Where Hospital = 'PLC Mcgee';

Update Healthcare
Set Hospital = 'Mcintosh PLC'
Where Hospital = 'PLC Mcintosh';

Update Healthcare
Set Hospital = 'Mckay PLC'
Where Hospital = 'PLC Mckay';

Update Healthcare
Set Hospital = 'Mcmahon PLC'
Where Hospital = 'PLC Mcmahon';

Update Healthcare
Set Hospital = 'Medina PLC'
Where Hospital = 'PLC Medina';

Update Healthcare
Set Hospital = 'Mejia PLC'
Where Hospital = 'PLC Mejia';

Update Healthcare
Set Hospital = 'Mendez PLC'
Where Hospital = 'PLC Mendez';

Update Healthcare
Set Hospital = 'Mendoza PLC'
Where Hospital = 'PLC Mendoza';

Update Healthcare
Set Hospital = 'Mercado PLC'
Where Hospital = 'PLC Mercado';

Update Healthcare
Set Hospital = 'Mercer PLC'
Where Hospital = 'PLC Mercer';

Update Healthcare
Set Hospital = 'Merritt PLC'
Where Hospital = 'PLC Merritt';

Update Healthcare
Set Hospital = 'Meyer PLC'
Where Hospital = 'PLC Meyer';

Update Healthcare
Set Hospital = 'Meza PLC'
Where Hospital = 'PLC Meza';

Update Healthcare
Set Hospital = 'Miller PLC'
Where Hospital = 'PLC Miller';

Update Healthcare
Set Hospital = 'Mitchell PLC'
Where Hospital = 'PLC Mitchell';

Update Healthcare
Set Hospital = 'Montes PLC'
Where Hospital = 'PLC Montes';

Update Healthcare
Set Hospital = 'Montgomery PLC'
Where Hospital = 'PLC Montgomery';

Update Healthcare
Set Hospital = 'Montoya PLC'
Where Hospital = 'PLC Montoya';

Update Healthcare
Set Hospital = 'Moody PLC'
Where Hospital = 'PLC Moody';

Update Healthcare
Set Hospital = 'Moore PLC'
Where Hospital = 'PLC Moore';

Update Healthcare
Set Hospital = 'Morales PLC'
Where Hospital = 'PLC Morales';

Update Healthcare
Set Hospital = 'Morgan PLC'
Where Hospital = 'PLC Morgan';

Update Healthcare
Set Hospital = 'Morris PLC'
Where Hospital = 'PLC Morris';

Update Healthcare
Set Hospital = 'Morrison PLC'
Where Hospital = 'PLC Morrison';

Update Healthcare
Set Hospital = 'Morrow PLC'
Where Hospital = 'PLC Morrow';

Update Healthcare
Set Hospital = 'Morton PLC'
Where Hospital = 'PLC Morton';

Update Healthcare
Set Hospital = 'Mosley PLC'
Where Hospital = 'PLC Mosley';

Update Healthcare
Set Hospital = 'Moss PLC'
Where Hospital = 'PLC Moss';

Update Healthcare
Set Hospital = 'Moyer PLC'
Where Hospital = 'PLC Moyer';

Update Healthcare
Set Hospital = 'Mueller PLC'
Where Hospital = 'PLC Mueller';

Update Healthcare
Set Hospital = 'Mullen PLC'
Where Hospital = 'PLC Mullen';

Update Healthcare
Set Hospital = 'Munoz PLC'
Where Hospital = 'PLC Munoz';

Update Healthcare
Set Hospital = 'Murphy PLC'
Where Hospital = 'PLC Murphy';

Update Healthcare
Set Hospital = 'Murray PLC'
Where Hospital = 'PLC Murray';

Update Healthcare
Set Hospital = 'Myers PLC'
Where Hospital = 'PLC Myers';

Update Healthcare
Set Hospital = 'Nash PLC'
Where Hospital = 'PLC Nash';

Update Healthcare
Set Hospital = 'Navarro PLC'
Where Hospital = 'PLC Navarro';

Update Healthcare
Set Hospital = 'Nelson PLC'
Where Hospital = 'PLC Nelson';

Update Healthcare
Set Hospital = 'Newman PLC'
Where Hospital = 'PLC Newman';

Update Healthcare
Set Hospital = 'Newton PLC'
Where Hospital = 'PLC Newton';

Update Healthcare
Set Hospital = 'Nichols PLC'
Where Hospital = 'PLC Nichols';

Update Healthcare
Set Hospital = 'Norman PLC'
Where Hospital = 'PLC Norman';

Update Healthcare
Set Hospital = 'Norton PLC'
Where Hospital = 'PLC Norton';

Update Healthcare
Set Hospital = 'Nunez PLC'
Where Hospital = 'PLC Nunez';

Update Healthcare
Set Hospital = 'Obrien PLC'
Where Hospital = 'PLC Obrien';

Update Healthcare
Set Hospital = 'Oconnor PLC'
Where Hospital = 'PLC Oconnor';

Update Healthcare
Set Hospital = 'Odonnell PLC'
Where Hospital = 'PLC Odonnell';

Update Healthcare
Set Hospital = 'Oliver PLC'
Where Hospital = 'PLC Oliver';

Update Healthcare
Set Hospital = 'Olson PLC'
Where Hospital = 'PLC Olson';

Update Healthcare
Set Hospital = 'Ortega PLC'
Where Hospital = 'PLC Ortega';

Update Healthcare
Set Hospital = 'Ortiz PLC'
Where Hospital = 'PLC Ortiz';

Update Healthcare
Set Hospital = 'Osborne PLC'
Where Hospital = 'PLC Osborne';

Update Healthcare
Set Hospital = 'Owen PLC'
Where Hospital = 'PLC Owen';

Update Healthcare
Set Hospital = 'Owens PLC'
Where Hospital = 'PLC Owens';

Update Healthcare
Set Hospital = 'Pacheco PLC'
Where Hospital = 'PLC Pacheco';

Update Healthcare
Set Hospital = 'Page PLC'
Where Hospital = 'PLC Page';

Update Healthcare
Set Hospital = 'Palmer PLC'
Where Hospital = 'PLC Palmer';

Update Healthcare
Set Hospital = 'Parker PLC'
Where Hospital = 'PLC Parker';

Update Healthcare
Set Hospital = 'Parks PLC'
Where Hospital = 'PLC Parks';

Update Healthcare
Set Hospital = 'Parrish PLC'
Where Hospital = 'PLC Parrish';

Update Healthcare
Set Hospital = 'Parsons PLC'
Where Hospital = 'PLC Parsons';

Update Healthcare
Set Hospital = 'Patel PLC'
Where Hospital = 'PLC Patel';

Update Healthcare
Set Hospital = 'Patrick PLC'
Where Hospital = 'PLC Patrick';

Update Healthcare
Set Hospital = 'Patterson PLC'
Where Hospital = 'PLC Patterson';

Update Healthcare
Set Hospital = 'Patton PLC'
Where Hospital = 'PLC Patton';

Update Healthcare
Set Hospital = 'Payne PLC'
Where Hospital = 'PLC Payne';

Update Healthcare
Set Hospital = 'Pearson PLC'
Where Hospital = 'PLC Pearson';

Update Healthcare
Set Hospital = 'Perez PLC'
Where Hospital = 'PLC Perez';

Update Healthcare
Set Hospital = 'Perkins PLC'
Where Hospital = 'PLC Perkins';

Update Healthcare
Set Hospital = 'Perry PLC'
Where Hospital = 'PLC Perry';

Update Healthcare
Set Hospital = 'Peters PLC'
Where Hospital = 'PLC Peters';

Update Healthcare
Set Hospital = 'Peterson PLC'
Where Hospital = 'PLC Peterson';

Update Healthcare
Set Hospital = 'Phillips PLC'
Where Hospital = 'PLC Phillips';

Update Healthcare
Set Hospital = 'Pierce PLC'
Where Hospital = 'PLC Pierce';

Update Healthcare
Set Hospital = 'Pitts PLC'
Where Hospital = 'PLC Pitts';

Update Healthcare
Set Hospital = 'Pollard PLC'
Where Hospital = 'PLC Pollard';

Update Healthcare
Set Hospital = 'Pope PLC'
Where Hospital = 'PLC Pope';

Update Healthcare
Set Hospital = 'Porter PLC'
Where Hospital = 'PLC Porter';

Update Healthcare
Set Hospital = 'Potter PLC'
Where Hospital = 'PLC Potter';

Update Healthcare
Set Hospital = 'Powers PLC'
Where Hospital = 'PLC Powers';

Update Healthcare
Set Hospital = 'Pratt PLC'
Where Hospital = 'PLC Pratt';

Update Healthcare
Set Hospital = 'Price PLC'
Where Hospital = 'PLC Price';

Update Healthcare
Set Hospital = 'Quinn PLC'
Where Hospital = 'PLC Quinn';

Update Healthcare
Set Hospital = 'Ramirez PLC'
Where Hospital = 'PLC Ramirez';

Update Healthcare
Set Hospital = 'Ramos PLC'
Where Hospital = 'PLC Ramos';

Update Healthcare
Set Hospital = 'Ramsey PLC'
Where Hospital = 'PLC Ramsey';

Update Healthcare
Set Hospital = 'Randall PLC'
Where Hospital = 'PLC Randall';

Update Healthcare
Set Hospital = 'Randolph PLC'
Where Hospital = 'PLC Randolph';

Update Healthcare
Set Hospital = 'Rasmussen PLC'
Where Hospital = 'PLC Rasmussen';

Update Healthcare
Set Hospital = 'Ray PLC'
Where Hospital = 'PLC Ray';

Update Healthcare
Set Hospital = 'Raymond PLC'
Where Hospital = 'PLC Raymond';

Update Healthcare
Set Hospital = 'Reed PLC'
Where Hospital = 'PLC Reed';

Update Healthcare
Set Hospital = 'Reese PLC'
Where Hospital = 'PLC Reese';

Update Healthcare
Set Hospital = 'Reeves PLC'
Where Hospital = 'PLC Reeves';

Update Healthcare
Set Hospital = 'Reid PLC'
Where Hospital = 'PLC Reid';

Update Healthcare
Set Hospital = 'Reyes PLC'
Where Hospital = 'PLC Reyes';

Update Healthcare
Set Hospital = 'Reynolds PLC'
Where Hospital = 'PLC Reynolds';

Update Healthcare
Set Hospital = 'Rhodes PLC'
Where Hospital = 'PLC Rhodes';

Update Healthcare
Set Hospital = 'Rice PLC'
Where Hospital = 'PLC Rice';

Update Healthcare
Set Hospital = 'Rich PLC'
Where Hospital = 'PLC Rich';

Update Healthcare
Set Hospital = 'Richard PLC'
Where Hospital = 'PLC Richard';

Update Healthcare
Set Hospital = 'Richardson PLC'
Where Hospital = 'PLC Richardson';

Update Healthcare
Set Hospital = 'Riley PLC'
Where Hospital = 'PLC Riley';

Update Healthcare
Set Hospital = 'Ritter PLC'
Where Hospital = 'PLC Ritter';

Update Healthcare
Set Hospital = 'Rivera PLC'
Where Hospital = 'PLC Rivera';

Update Healthcare
Set Hospital = 'Roberson PLC'
Where Hospital = 'PLC Roberson';

Update Healthcare
Set Hospital = 'Roberts PLC'
Where Hospital = 'PLC Roberts';

Update Healthcare
Set Hospital = 'Robertson PLC'
Where Hospital = 'PLC Robertson';

Update Healthcare
Set Hospital = 'Robinson PLC'
Where Hospital = 'PLC Robinson';

Update Healthcare
Set Hospital = 'Rodgers PLC'
Where Hospital = 'PLC Rodgers';

Update Healthcare
Set Hospital = 'Rodriguez PLC'
Where Hospital = 'PLC Rodriguez';

Update Healthcare
Set Hospital = 'Rogers PLC'
Where Hospital = 'PLC Rogers';

Update Healthcare
Set Hospital = 'Romero PLC'
Where Hospital = 'PLC Romero';

Update Healthcare
Set Hospital = 'Rosales PLC'
Where Hospital = 'PLC Rosales';

Update Healthcare
Set Hospital = 'Rose PLC'
Where Hospital = 'PLC Rose';

Update Healthcare
Set Hospital = 'Ross PLC'
Where Hospital = 'PLC Ross';

Update Healthcare
Set Hospital = 'Roy PLC'
Where Hospital = 'PLC Roy';

Update Healthcare
Set Hospital = 'Ruiz PLC'
Where Hospital = 'PLC Ruiz';

Update Healthcare
Set Hospital = 'Russell PLC'
Where Hospital = 'PLC Russell';

Update Healthcare
Set Hospital = 'Ryan PLC'
Where Hospital = 'PLC Ryan';

Update Healthcare
Set Hospital = 'Salinas PLC'
Where Hospital = 'PLC Salinas';

Update Healthcare
Set Hospital = 'Sanchez PLC'
Where Hospital = 'PLC Sanchez';

Update Healthcare
Set Hospital = 'Sanders PLC'
Where Hospital = 'PLC Sanders';

Update Healthcare
Set Hospital = 'Sanford PLC'
Where Hospital = 'PLC Sanford';

Update Healthcare
Set Hospital = 'Santiago PLC'
Where Hospital = 'PLC Santiago';

Update Healthcare
Set Hospital = 'Santos PLC'
Where Hospital = 'PLC Santos';

Update Healthcare
Set Hospital = 'Saunders PLC'
Where Hospital = 'PLC Saunders';

Update Healthcare
Set Hospital = 'Savage PLC'
Where Hospital = 'PLC Savage';

Update Healthcare
Set Hospital = 'Schmidt PLC'
Where Hospital = 'PLC Schmidt';

Update Healthcare
Set Hospital = 'Schmitt PLC'
Where Hospital = 'PLC Schmitt';

Update Healthcare
Set Hospital = 'Schneider PLC'
Where Hospital = 'PLC Schneider';

Update Healthcare
Set Hospital = 'Schroeder PLC'
Where Hospital = 'PLC Schroeder';

Update Healthcare
Set Hospital = 'Schultz PLC'
Where Hospital = 'PLC Schultz';

Update Healthcare
Set Hospital = 'Schwartz PLC'
Where Hospital = 'PLC Schwartz';

Update Healthcare
Set Hospital = 'Scott PLC'
Where Hospital = 'PLC Scott';

Update Healthcare
Set Hospital = 'Shaw PLC'
Where Hospital = 'PLC Shaw';

Update Healthcare
Set Hospital = 'Shepherd PLC'
Where Hospital = 'PLC Shepherd';

Update Healthcare
Set Hospital = 'Sheppard PLC'
Where Hospital = 'PLC Sheppard';

Update Healthcare
Set Hospital = 'Shields PLC'
Where Hospital = 'PLC Shields';

Update Healthcare
Set Hospital = 'Short PLC'
Where Hospital = 'PLC Short';

Update Healthcare
Set Hospital = 'Silva PLC'
Where Hospital = 'PLC Silva';

Update Healthcare
Set Hospital = 'Simmons PLC'
Where Hospital = 'PLC Simmons';

Update Healthcare
Set Hospital = 'Simpson PLC'
Where Hospital = 'PLC Simpson';

Update Healthcare
Set Hospital = 'Singh PLC'
Where Hospital = 'PLC Singh';

Update Healthcare
Set Hospital = 'Small PLC'
Where Hospital = 'PLC Small';

Update Healthcare
Set Hospital = 'Smith PLC'
Where Hospital = 'PLC Smith';

Update Healthcare
Set Hospital = 'Snyder PLC'
Where Hospital = 'PLC Snyder';

Update Healthcare
Set Hospital = 'Solis PLC'
Where Hospital = 'PLC Solis';

Update Healthcare
Set Hospital = 'Soto PLC'
Where Hospital = 'PLC Soto';

Update Healthcare
Set Hospital = 'Spears PLC'
Where Hospital = 'PLC Spears';

Update Healthcare
Set Hospital = 'Spencer PLC'
Where Hospital = 'PLC Spencer';

Update Healthcare
Set Hospital = 'Stafford PLC'
Where Hospital = 'PLC Stafford';

Update Healthcare
Set Hospital = 'Stanley PLC'
Where Hospital = 'PLC Stanley';

Update Healthcare
Set Hospital = 'Stanton PLC'
Where Hospital = 'PLC Stanton';

Update Healthcare
Set Hospital = 'Stevens PLC'
Where Hospital = 'PLC Stevens';

Update Healthcare
Set Hospital = 'Stevenson PLC'
Where Hospital = 'PLC Stevenson';

Update Healthcare
Set Hospital = 'Stewart PLC'
Where Hospital = 'PLC Stewart';

Update Healthcare
Set Hospital = 'Stokes PLC'
Where Hospital = 'PLC Stokes';

Update Healthcare
Set Hospital = 'Stone PLC'
Where Hospital = 'PLC Stone';

Update Healthcare
Set Hospital = 'Strickland PLC'
Where Hospital = 'PLC Strickland';

Update Healthcare
Set Hospital = 'Sullivan PLC'
Where Hospital = 'PLC Sullivan';

Update Healthcare
Set Hospital = 'Sutton PLC'
Where Hospital = 'PLC Sutton';

Update Healthcare
Set Hospital = 'Swanson PLC'
Where Hospital = 'PLC Swanson';

Update Healthcare
Set Hospital = 'Sweeney PLC'
Where Hospital = 'PLC Sweeney';

Update Healthcare
Set Hospital = 'Taylor PLC'
Where Hospital = 'PLC Taylor';

Update Healthcare
Set Hospital = 'Terrell PLC'
Where Hospital = 'PLC Terrell';

Update Healthcare
Set Hospital = 'Thomas PLC'
Where Hospital = 'PLC Thomas';

Update Healthcare
Set Hospital = 'Thompson PLC'
Where Hospital = 'PLC Thompson';

Update Healthcare
Set Hospital = 'Todd PLC'
Where Hospital = 'PLC Todd';

Update Healthcare
Set Hospital = 'Torres PLC'
Where Hospital = 'PLC Torres';

Update Healthcare
Set Hospital = 'Trujillo PLC'
Where Hospital = 'PLC Trujillo';

Update Healthcare
Set Hospital = 'Tucker PLC'
Where Hospital = 'PLC Tucker';

Update Healthcare
Set Hospital = 'Valdez PLC'
Where Hospital = 'PLC Valdez';

Update Healthcare
Set Hospital = 'Valenzuela PLC'
Where Hospital = 'PLC Valenzuela';

Update Healthcare
Set Hospital = 'Vance PLC'
Where Hospital = 'PLC Vance';

Update Healthcare
Set Hospital = 'Vargas PLC'
Where Hospital = 'PLC Vargas';

Update Healthcare
Set Hospital = 'Vasquez PLC'
Where Hospital = 'PLC Vasquez';

Update Healthcare
Set Hospital = 'Vaughan PLC'
Where Hospital = 'PLC Vaughan';

Update Healthcare
Set Hospital = 'Vaughn PLC'
Where Hospital = 'PLC Vaughn';

Update Healthcare
Set Hospital = 'Vega PLC'
Where Hospital = 'PLC Vega';

Update Healthcare
Set Hospital = 'Velazquez PLC'
Where Hospital = 'PLC Velazquez';

Update Healthcare
Set Hospital = 'Villegas PLC'
Where Hospital = 'PLC Villegas';

Update Healthcare
Set Hospital = 'Vincent PLC'
Where Hospital = 'PLC Vincent';

Update Healthcare
Set Hospital = 'Wade PLC'
Where Hospital = 'PLC Wade';

Update Healthcare
Set Hospital = 'Walker PLC'
Where Hospital = 'PLC Walker';

Update Healthcare
Set Hospital = 'Wall PLC'
Where Hospital = 'PLC Wall';

Update Healthcare
Set Hospital = 'Wallace PLC'
Where Hospital = 'PLC Wallace';

Update Healthcare
Set Hospital = 'Walsh PLC'
Where Hospital = 'PLC Walsh';

Update Healthcare
Set Hospital = 'Walters PLC'
Where Hospital = 'PLC Walters';

Update Healthcare
Set Hospital = 'Walton PLC'
Where Hospital = 'PLC Walton';

Update Healthcare
Set Hospital = 'Ward PLC'
Where Hospital = 'PLC Ward';

Update Healthcare
Set Hospital = 'Ware PLC'
Where Hospital = 'PLC Ware';

Update Healthcare
Set Hospital = 'Warren PLC'
Where Hospital = 'PLC Warren';

Update Healthcare
Set Hospital = 'Washington PLC'
Where Hospital = 'PLC Washington';

Update Healthcare
Set Hospital = 'Waters PLC'
Where Hospital = 'PLC Waters';

Update Healthcare
Set Hospital = 'Watkins PLC'
Where Hospital = 'PLC Watkins';

Update Healthcare
Set Hospital = 'Watson PLC'
Where Hospital = 'PLC Watson';

Update Healthcare
Set Hospital = 'Weaver PLC'
Where Hospital = 'PLC Weaver';

Update Healthcare
Set Hospital = 'Webb PLC'
Where Hospital = 'PLC Webb';

Update Healthcare
Set Hospital = 'Webster PLC'
Where Hospital = 'PLC Webster';

Update Healthcare
Set Hospital = 'Weiss PLC'
Where Hospital = 'PLC Weiss';

Update Healthcare
Set Hospital = 'Wells PLC'
Where Hospital = 'PLC Wells';

Update Healthcare
Set Hospital = 'Werner PLC'
Where Hospital = 'PLC Werner';

Update Healthcare
Set Hospital = 'West PLC'
Where Hospital = 'PLC West';

Update Healthcare
Set Hospital = 'Wheeler PLC'
Where Hospital = 'PLC Wheeler';

Update Healthcare
Set Hospital = 'Whitaker PLC'
Where Hospital = 'PLC Whitaker';

Update Healthcare
Set Hospital = 'White PLC'
Where Hospital = 'PLC White';

Update Healthcare
Set Hospital = 'Wiley PLC'
Where Hospital = 'PLC Wiley';

Update Healthcare
Set Hospital = 'Wilkerson PLC'
Where Hospital = 'PLC Wilkerson';

Update Healthcare
Set Hospital = 'Williams PLC'
Where Hospital = 'PLC Williams';

Update Healthcare
Set Hospital = 'Williamson PLC'
Where Hospital = 'PLC Williamson';

Update Healthcare
Set Hospital = 'Willis PLC'
Where Hospital = 'PLC Willis';

Update Healthcare
Set Hospital = 'Wilson PLC'
Where Hospital = 'PLC Wilson';

Update Healthcare
Set Hospital = 'Winters PLC'
Where Hospital = 'PLC Winters';

Update Healthcare
Set Hospital = 'Wolfe PLC'
Where Hospital = 'PLC Wolfe';

Update Healthcare
Set Hospital = 'Wong PLC'
Where Hospital = 'PLC Wong';

Update Healthcare
Set Hospital = 'Woodard PLC'
Where Hospital = 'PLC Woodard';

Update Healthcare
Set Hospital = 'Woods PLC'
Where Hospital = 'PLC Woods';

Update Healthcare
Set Hospital = 'Woodward PLC'
Where Hospital = 'PLC Woodward';

Update Healthcare
Set Hospital = 'Wright PLC'
Where Hospital = 'PLC Wright';

Update Healthcare
Set Hospital = 'Wyatt PLC'
Where Hospital = 'PLC Wyatt';

Update Healthcare
Set Hospital = 'Yates PLC'
Where Hospital = 'PLC Yates';

Update Healthcare
Set Hospital = 'York PLC'
Where Hospital = 'PLC York';

Update Healthcare
Set Hospital = 'Young PLC'
Where Hospital = 'PLC Young';

Update Healthcare
Set Hospital = 'Zamora PLC'
Where Hospital = 'PLC Zamora';

Update Healthcare
Set Hospital = 'Zavala PLC'
Where Hospital = 'PLC Zavala';

Update Healthcare
Set Hospital = 'Zhang PLC'
Where Hospital = 'PLC Zhang';

Update Healthcare
Set Hospital = 'Zimmerman PLC'
Where Hospital = 'PLC Zimmerman';

Update Healthcare
Set Hospital = 'Zuniga PLC'
Where Hospital = 'PLC Zuniga';

Update Healthcare
Set Hospital = 'Acevedo LLC'
Where Hospital = 'LLC Acevedo';

Update Healthcare
Set Hospital = 'Adams LLC'
Where Hospital = 'LLC Adams';

Update Healthcare
Set Hospital = 'Aguilar LLC'
Where Hospital = 'LLC Aguilar';

Update Healthcare
Set Hospital = 'Alexander LLC'
Where Hospital = 'LLC Alexander';

Update Healthcare
Set Hospital = 'Allen LLC'
Where Hospital = 'LLC Allen';

Update Healthcare
Set Hospital = 'Alvarez LLC'
Where Hospital = 'LLC Alvarez';

Update Healthcare
Set Hospital = 'Anderson LLC'
Where Hospital = 'LLC Anderson';

Update Healthcare
Set Hospital = 'Andrews LLC'
Where Hospital = 'LLC Andrews';

Update Healthcare
Set Hospital = 'Archer LLC'
Where Hospital = 'LLC Archer';

Update Healthcare
Set Hospital = 'Arellano LLC'
Where Hospital = 'LLC Arellano';

Update Healthcare
Set Hospital = 'Armstrong LLC'
Where Hospital = 'LLC Armstrong';

Update Healthcare
Set Hospital = 'Arroyo LLC'
Where Hospital = 'LLC Arroyo';

Update Healthcare
Set Hospital = 'Atkinson LLC'
Where Hospital = 'LLC Atkinson';

Update Healthcare
Set Hospital = 'Austin LLC'
Where Hospital = 'LLC Austin';

Update Healthcare
Set Hospital = 'Avery LLC'
Where Hospital = 'LLC Avery';

Update Healthcare
Set Hospital = 'Ayala LLC'
Where Hospital = 'LLC Ayala';

Update Healthcare
Set Hospital = 'Ayers LLC'
Where Hospital = 'LLC Ayers';

Update Healthcare
Set Hospital = 'Bailey LLC'
Where Hospital = 'LLC Bailey';

Update Healthcare
Set Hospital = 'Baird LLC'
Where Hospital = 'LLC Baird';

Update Healthcare
Set Hospital = 'Baker LLC'
Where Hospital = 'LLC Baker';

Update Healthcare
Set Hospital = 'Baldwin LLC'
Where Hospital = 'LLC Baldwin';

Update Healthcare
Set Hospital = 'Ball LLC'
Where Hospital = 'LLC Ball';

Update Healthcare
Set Hospital = 'Ballard LLC'
Where Hospital = 'LLC Ballard';

Update Healthcare
Set Hospital = 'Barber LLC'
Where Hospital = 'LLC Barber';

Update Healthcare
Set Hospital = 'Barnes LLC'
Where Hospital = 'LLC Barnes';

Update Healthcare
Set Hospital = 'Barrera LLC'
Where Hospital = 'LLC Barrera';

Update Healthcare
Set Hospital = 'Barrett LLC'
Where Hospital = 'LLC Barrett';

Update Healthcare
Set Hospital = 'Bartlett LLC'
Where Hospital = 'LLC Bartlett';

Update Healthcare
Set Hospital = 'Barton LLC'
Where Hospital = 'LLC Barton';

Update Healthcare
Set Hospital = 'Bates LLC'
Where Hospital = 'LLC Bates';

Update Healthcare
Set Hospital = 'Bautista LLC'
Where Hospital = 'LLC Bautista';

Update Healthcare
Set Hospital = 'Bell LLC'
Where Hospital = 'LLC Bell';

Update Healthcare
Set Hospital = 'Benjamin LLC'
Where Hospital = 'LLC Benjamin';

Update Healthcare
Set Hospital = 'Bennett LLC'
Where Hospital = 'LLC Bennett';

Update Healthcare
Set Hospital = 'Benson LLC'
Where Hospital = 'LLC Benson';

Update Healthcare
Set Hospital = 'Benton LLC'
Where Hospital = 'LLC Benton';

Update Healthcare
Set Hospital = 'Berg LLC'
Where Hospital = 'LLC Berg';

Update Healthcare
Set Hospital = 'Berry LLC'
Where Hospital = 'LLC Berry';

Update Healthcare
Set Hospital = 'Bishop LLC'
Where Hospital = 'LLC Bishop';

Update Healthcare
Set Hospital = 'Black LLC'
Where Hospital = 'LLC Black';

Update Healthcare
Set Hospital = 'Blackburn LLC'
Where Hospital = 'LLC Blackburn';

Update Healthcare
Set Hospital = 'Blair LLC'
Where Hospital = 'LLC Blair';

Update Healthcare
Set Hospital = 'Blanchard LLC'
Where Hospital = 'LLC Blanchard';

Update Healthcare
Set Hospital = 'Boone LLC'
Where Hospital = 'LLC Boone';

Update Healthcare
Set Hospital = 'Bowers LLC'
Where Hospital = 'LLC Bowers';

Update Healthcare
Set Hospital = 'Bowman LLC'
Where Hospital = 'LLC Bowman';

Update Healthcare
Set Hospital = 'Boyd LLC'
Where Hospital = 'LLC Boyd';

Update Healthcare
Set Hospital = 'Boyer LLC'
Where Hospital = 'LLC Boyer';

Update Healthcare
Set Hospital = 'Boyle LLC'
Where Hospital = 'LLC Boyle';

Update Healthcare
Set Hospital = 'Bradley LLC'
Where Hospital = 'LLC Bradley';

Update Healthcare
Set Hospital = 'Brady LLC'
Where Hospital = 'LLC Brady';

Update Healthcare
Set Hospital = 'Brewer LLC'
Where Hospital = 'LLC Brewer';

Update Healthcare
Set Hospital = 'Bridges LLC'
Where Hospital = 'LLC Bridges';

Update Healthcare
Set Hospital = 'Brock LLC'
Where Hospital = 'LLC Brock';

Update Healthcare
Set Hospital = 'Brooks LLC'
Where Hospital = 'LLC Brooks';

Update Healthcare
Set Hospital = 'Brown LLC'
Where Hospital = 'LLC Brown';

Update Healthcare
Set Hospital = 'Buchanan LLC'
Where Hospital = 'LLC Buchanan';

Update Healthcare
Set Hospital = 'Bullock LLC'
Where Hospital = 'LLC Bullock';

Update Healthcare
Set Hospital = 'Burgess LLC'
Where Hospital = 'LLC Burgess';

Update Healthcare
Set Hospital = 'Bush LLC'
Where Hospital = 'LLC Bush';

Update Healthcare
Set Hospital = 'Butler LLC'
Where Hospital = 'LLC Butler';

Update Healthcare
Set Hospital = 'Byrd LLC'
Where Hospital = 'LLC Byrd';

Update Healthcare
Set Hospital = 'Cabrera LLC'
Where Hospital = 'LLC Cabrera';

Update Healthcare
Set Hospital = 'Calderon LLC'
Where Hospital = 'LLC Calderon';

Update Healthcare
Set Hospital = 'Caldwell LLC'
Where Hospital = 'LLC Caldwell';

Update Healthcare
Set Hospital = 'Camacho LLC'
Where Hospital = 'LLC Camacho';

Update Healthcare
Set Hospital = 'Campbell LLC'
Where Hospital = 'LLC Campbell';

Update Healthcare
Set Hospital = 'Cannon LLC'
Where Hospital = 'LLC Cannon';

Update Healthcare
Set Hospital = 'Cantrell LLC'
Where Hospital = 'LLC Cantrell';

Update Healthcare
Set Hospital = 'Carey LLC'
Where Hospital = 'LLC Carey';

Update Healthcare
Set Hospital = 'Carpenter LLC'
Where Hospital = 'LLC Carpenter';

Update Healthcare
Set Hospital = 'Carr LLC'
Where Hospital = 'LLC Carr';

Update Healthcare
Set Hospital = 'Carroll LLC'
Where Hospital = 'LLC Carroll';

Update Healthcare
Set Hospital = 'Carter LLC'
Where Hospital = 'LLC Carter';

Update Healthcare
Set Hospital = 'Casey LLC'
Where Hospital = 'LLC Casey';

Update Healthcare
Set Hospital = 'Castaneda LLC'
Where Hospital = 'LLC Castaneda';

Update Healthcare
Set Hospital = 'Castillo LLC'
Where Hospital = 'LLC Castillo';

Update Healthcare
Set Hospital = 'Castro LLC'
Where Hospital = 'LLC Castro';

Update Healthcare
Set Hospital = 'Chandler LLC'
Where Hospital = 'LLC Chandler';

Update Healthcare
Set Hospital = 'Chaney LLC'
Where Hospital = 'LLC Chaney';

Update Healthcare
Set Hospital = 'Chang LLC'
Where Hospital = 'LLC Chang';

Update Healthcare
Set Hospital = 'Chase LLC'
Where Hospital = 'LLC Chase';

Update Healthcare
Set Hospital = 'Chavez LLC'
Where Hospital = 'LLC Chavez';

Update Healthcare
Set Hospital = 'Chen LLC'
Where Hospital = 'LLC Chen';

Update Healthcare
Set Hospital = 'Cherry LLC'
Where Hospital = 'LLC Cherry';

Update Healthcare
Set Hospital = 'Christian LLC'
Where Hospital = 'LLC Christian';

Update Healthcare
Set Hospital = 'Clark LLC'
Where Hospital = 'LLC Clark';

Update Healthcare
Set Hospital = 'Cobb LLC'
Where Hospital = 'LLC Cobb';

Update Healthcare
Set Hospital = 'Cole LLC'
Where Hospital = 'LLC Cole';

Update Healthcare
Set Hospital = 'Coleman LLC'
Where Hospital = 'LLC Coleman';

Update Healthcare
Set Hospital = 'Collins LLC'
Where Hospital = 'LLC Collins';

Update Healthcare
Set Hospital = 'Colon LLC'
Where Hospital = 'LLC Colon';

Update Healthcare
Set Hospital = 'Combs LLC'
Where Hospital = 'LLC Combs';

Update Healthcare
Set Hospital = 'Compton LLC'
Where Hospital = 'LLC Compton';

Update Healthcare
Set Hospital = 'Conley LLC'
Where Hospital = 'LLC Conley';

Update Healthcare
Set Hospital = 'Cook LLC'
Where Hospital = 'LLC Cook';

Update Healthcare
Set Hospital = 'Cooley LLC'
Where Hospital = 'LLC Cooley';

Update Healthcare
Set Hospital = 'Cooper LLC'
Where Hospital = 'LLC Cooper';

Update Healthcare
Set Hospital = 'Cowan LLC'
Where Hospital = 'LLC Cowan';

Update Healthcare
Set Hospital = 'Cox LLC'
Where Hospital = 'LLC Cox';

Update Healthcare
Set Hospital = 'Craig LLC'
Where Hospital = 'LLC Craig';

Update Healthcare
Set Hospital = 'Crane LLC'
Where Hospital = 'LLC Crane';

Update Healthcare
Set Hospital = 'Crawford LLC'
Where Hospital = 'LLC Crawford';

Update Healthcare
Set Hospital = 'Crosby LLC'
Where Hospital = 'LLC Crosby';

Update Healthcare
Set Hospital = 'Cross LLC'
Where Hospital = 'LLC Cross';

Update Healthcare
Set Hospital = 'Cruz LLC'
Where Hospital = 'LLC Cruz';

Update Healthcare
Set Hospital = 'Cunningham LLC'
Where Hospital = 'LLC Cunningham';

Update Healthcare
Set Hospital = 'Curry LLC'
Where Hospital = 'LLC Curry';

Update Healthcare
Set Hospital = 'Curtis LLC'
Where Hospital = 'LLC Curtis';

Update Healthcare
Set Hospital = 'Daniel LLC'
Where Hospital = 'LLC Daniel';

Update Healthcare
Set Hospital = 'Daniels LLC'
Where Hospital = 'LLC Daniels';

Update Healthcare
Set Hospital = 'David LLC'
Where Hospital = 'LLC David';

Update Healthcare
Set Hospital = 'Davis LLC'
Where Hospital = 'LLC Davis';

Update Healthcare
Set Hospital = 'Dean LLC'
Where Hospital = 'LLC Dean';

Update Healthcare
Set Hospital = 'Delgado LLC'
Where Hospital = 'LLC Delgado';

Update Healthcare
Set Hospital = 'Diaz LLC'
Where Hospital = 'LLC Diaz';

Update Healthcare
Set Hospital = 'Dickerson LLC'
Where Hospital = 'LLC Dickerson';

Update Healthcare
Set Hospital = 'Dixon LLC'
Where Hospital = 'LLC Dixon';

Update Healthcare
Set Hospital = 'Donovan LLC'
Where Hospital = 'LLC Donovan';

Update Healthcare
Set Hospital = 'Dorsey LLC'
Where Hospital = 'LLC Dorsey';

Update Healthcare
Set Hospital = 'Dougherty LLC'
Where Hospital = 'LLC Dougherty';

Update Healthcare
Set Hospital = 'Douglas LLC'
Where Hospital = 'LLC Douglas';

Update Healthcare
Set Hospital = 'Downs LLC'
Where Hospital = 'LLC Downs';

Update Healthcare
Set Hospital = 'Dudley LLC'
Where Hospital = 'LLC Dudley';

Update Healthcare
Set Hospital = 'Dunn LLC'
Where Hospital = 'LLC Dunn';

Update Healthcare
Set Hospital = 'Durham LLC'
Where Hospital = 'LLC Durham';

Update Healthcare
Set Hospital = 'Eaton LLC'
Where Hospital = 'LLC Eaton';

Update Healthcare
Set Hospital = 'Edwards LLC'
Where Hospital = 'LLC Edwards';

Update Healthcare
Set Hospital = 'Elliott LLC'
Where Hospital = 'LLC Elliott';

Update Healthcare
Set Hospital = 'Ellis LLC'
Where Hospital = 'LLC Ellis';

Update Healthcare
Set Hospital = 'English LLC'
Where Hospital = 'LLC English';

Update Healthcare
Set Hospital = 'Espinoza LLC'
Where Hospital = 'LLC Espinoza';

Update Healthcare
Set Hospital = 'Estrada LLC'
Where Hospital = 'LLC Estrada';

Update Healthcare
Set Hospital = 'Evans LLC'
Where Hospital = 'LLC Evans';

Update Healthcare
Set Hospital = 'Farrell LLC'
Where Hospital = 'LLC Farrell';

Update Healthcare
Set Hospital = 'Ferguson LLC'
Where Hospital = 'LLC Ferguson';

Update Healthcare
Set Hospital = 'Fernandez LLC'
Where Hospital = 'LLC Fernandez';

Update Healthcare
Set Hospital = 'Fields LLC'
Where Hospital = 'LLC Fields';

Update Healthcare
Set Hospital = 'Finley LLC'
Where Hospital = 'LLC Finley';

Update Healthcare
Set Hospital = 'Fisher LLC'
Where Hospital = 'LLC Fisher';

Update Healthcare
Set Hospital = 'Fitzgerald LLC'
Where Hospital = 'LLC Fitzgerald';

Update Healthcare
Set Hospital = 'Fleming LLC'
Where Hospital = 'LLC Fleming';

Update Healthcare
Set Hospital = 'Fletcher LLC'
Where Hospital = 'LLC Fletcher';

Update Healthcare
Set Hospital = 'Flores LLC'
Where Hospital = 'LLC Flores';

Update Healthcare
Set Hospital = 'Floyd LLC'
Where Hospital = 'LLC Floyd';

Update Healthcare
Set Hospital = 'Flynn LLC'
Where Hospital = 'LLC Flynn';

Update Healthcare
Set Hospital = 'Foster LLC'
Where Hospital = 'LLC Foster';

Update Healthcare
Set Hospital = 'Fowler LLC'
Where Hospital = 'LLC Fowler';

Update Healthcare
Set Hospital = 'Fox LLC'
Where Hospital = 'LLC Fox';

Update Healthcare
Set Hospital = 'Francis LLC'
Where Hospital = 'LLC Francis';

Update Healthcare
Set Hospital = 'Frank LLC'
Where Hospital = 'LLC Frank';

Update Healthcare
Set Hospital = 'Freeman LLC'
Where Hospital = 'LLC Freeman';

Update Healthcare
Set Hospital = 'Frye LLC'
Where Hospital = 'LLC Frye';

Update Healthcare
Set Hospital = 'Fuller LLC'
Where Hospital = 'LLC Fuller';

Update Healthcare
Set Hospital = 'Gallagher LLC'
Where Hospital = 'LLC Gallagher';

Update Healthcare
Set Hospital = 'Gamble LLC'
Where Hospital = 'LLC Gamble';

Update Healthcare
Set Hospital = 'Garcia LLC'
Where Hospital = 'LLC Garcia';

Update Healthcare
Set Hospital = 'Gardner LLC'
Where Hospital = 'LLC Gardner';

Update Healthcare
Set Hospital = 'Garner LLC'
Where Hospital = 'LLC Garner';

Update Healthcare
Set Hospital = 'Garrett LLC'
Where Hospital = 'LLC Garrett';

Update Healthcare
Set Hospital = 'Garza LLC'
Where Hospital = 'LLC Garza';

Update Healthcare
Set Hospital = 'Gates LLC'
Where Hospital = 'LLC Gates';

Update Healthcare
Set Hospital = 'George LLC'
Where Hospital = 'LLC George';

Update Healthcare
Set Hospital = 'Gibson LLC'
Where Hospital = 'LLC Gibson';

Update Healthcare
Set Hospital = 'Gilbert LLC'
Where Hospital = 'LLC Gilbert';

Update Healthcare
Set Hospital = 'Gill LLC'
Where Hospital = 'LLC Gill';

Update Healthcare
Set Hospital = 'Gilmore LLC'
Where Hospital = 'LLC Gilmore';

Update Healthcare
Set Hospital = 'Glass LLC'
Where Hospital = 'LLC Glass';

Update Healthcare
Set Hospital = 'Glenn LLC'
Where Hospital = 'LLC Glenn';

Update Healthcare
Set Hospital = 'Golden LLC'
Where Hospital = 'LLC Golden';

Update Healthcare
Set Hospital = 'Gonzales LLC'
Where Hospital = 'LLC Gonzales';

Update Healthcare
Set Hospital = 'Gonzalez LLC'
Where Hospital = 'LLC Gonzalez';

Update Healthcare
Set Hospital = 'Gordon LLC'
Where Hospital = 'LLC Gordon';

Update Healthcare
Set Hospital = 'Graham LLC'
Where Hospital = 'LLC Graham';

Update Healthcare
Set Hospital = 'Grant LLC'
Where Hospital = 'LLC Grant';

Update Healthcare
Set Hospital = 'Gray LLC'
Where Hospital = 'LLC Gray';

Update Healthcare
Set Hospital = 'Green LLC'
Where Hospital = 'LLC Green';

Update Healthcare
Set Hospital = 'Griffin LLC'
Where Hospital = 'LLC Griffin';

Update Healthcare
Set Hospital = 'Grimes LLC'
Where Hospital = 'LLC Grimes';

Update Healthcare
Set Hospital = 'Gross LLC'
Where Hospital = 'LLC Gross';

Update Healthcare
Set Hospital = 'Guerra LLC'
Where Hospital = 'LLC Guerra';

Update Healthcare
Set Hospital = 'Gutierrez LLC'
Where Hospital = 'LLC Gutierrez';

Update Healthcare
Set Hospital = 'Guzman LLC'
Where Hospital = 'LLC Guzman';

Update Healthcare
Set Hospital = 'Hahn LLC'
Where Hospital = 'LLC Hahn';

Update Healthcare
Set Hospital = 'Hale LLC'
Where Hospital = 'LLC Hale';

Update Healthcare
Set Hospital = 'Hall LLC'
Where Hospital = 'LLC Hall';

Update Healthcare
Set Hospital = 'Hamilton LLC'
Where Hospital = 'LLC Hamilton';

Update Healthcare
Set Hospital = 'Hammond LLC'
Where Hospital = 'LLC Hammond';

Update Healthcare
Set Hospital = 'Hancock LLC'
Where Hospital = 'LLC Hancock';

Update Healthcare
Set Hospital = 'Hansen LLC'
Where Hospital = 'LLC Hansen';

Update Healthcare
Set Hospital = 'Hanson LLC'
Where Hospital = 'LLC Hanson';

Update Healthcare
Set Hospital = 'Hardin LLC'
Where Hospital = 'LLC Hardin';

Update Healthcare
Set Hospital = 'Harding LLC'
Where Hospital = 'LLC Harding';

Update Healthcare
Set Hospital = 'Hardy LLC'
Where Hospital = 'LLC Hardy';

Update Healthcare
Set Hospital = 'Harper LLC'
Where Hospital = 'LLC Harper';

Update Healthcare
Set Hospital = 'Harrell LLC'
Where Hospital = 'LLC Harrell';

Update Healthcare
Set Hospital = 'Harrington LLC'
Where Hospital = 'LLC Harrington';

Update Healthcare
Set Hospital = 'Harris LLC'
Where Hospital = 'LLC Harris';

Update Healthcare
Set Hospital = 'Harrison LLC'
Where Hospital = 'LLC Harrison';

Update Healthcare
Set Hospital = 'Harvey LLC'
Where Hospital = 'LLC Harvey';

Update Healthcare
Set Hospital = 'Hatfield LLC'
Where Hospital = 'LLC Hatfield';

Update Healthcare
Set Hospital = 'Hawkins LLC'
Where Hospital = 'LLC Hawkins';

Update Healthcare
Set Hospital = 'Hayes LLC'
Where Hospital = 'LLC Hayes';

Update Healthcare
Set Hospital = 'Haynes LLC'
Where Hospital = 'LLC Haynes';

Update Healthcare
Set Hospital = 'Heath LLC'
Where Hospital = 'LLC Heath';

Update Healthcare
Set Hospital = 'Hebert LLC'
Where Hospital = 'LLC Hebert';

Update Healthcare
Set Hospital = 'Henderson LLC'
Where Hospital = 'LLC Henderson';

Update Healthcare
Set Hospital = 'Hendrix LLC'
Where Hospital = 'LLC Hendrix';

Update Healthcare
Set Hospital = 'Henson LLC'
Where Hospital = 'LLC Henson';

Update Healthcare
Set Hospital = 'Hernandez LLC'
Where Hospital = 'LLC Hernandez';

Update Healthcare
Set Hospital = 'Hill LLC'
Where Hospital = 'LLC Hill';

Update Healthcare
Set Hospital = 'Hines LLC'
Where Hospital = 'LLC Hines';

Update Healthcare
Set Hospital = 'Hinton LLC'
Where Hospital = 'LLC Hinton';

Update Healthcare
Set Hospital = 'Ho LLC'
Where Hospital = 'LLC Ho';

Update Healthcare
Set Hospital = 'Hodge LLC'
Where Hospital = 'LLC Hodge';

Update Healthcare
Set Hospital = 'Hodges LLC'
Where Hospital = 'LLC Hodges';

Update Healthcare
Set Hospital = 'Holland LLC'
Where Hospital = 'LLC Holland';

Update Healthcare
Set Hospital = 'Holloway LLC'
Where Hospital = 'LLC Holloway';

Update Healthcare
Set Hospital = 'Holmes LLC'
Where Hospital = 'LLC Holmes';

Update Healthcare
Set Hospital = 'Hooper LLC'
Where Hospital = 'LLC Hooper';

Update Healthcare
Set Hospital = 'Hopkins LLC'
Where Hospital = 'LLC Hopkins';

Update Healthcare
Set Hospital = 'Horn LLC'
Where Hospital = 'LLC Horn';

Update Healthcare
Set Hospital = 'Horton LLC'
Where Hospital = 'LLC Horton';

Update Healthcare
Set Hospital = 'Houston LLC'
Where Hospital = 'LLC Houston';

Update Healthcare
Set Hospital = 'Howard LLC'
Where Hospital = 'LLC Howard';

Update Healthcare
Set Hospital = 'Howe LLC'
Where Hospital = 'LLC Howe';

Update Healthcare
Set Hospital = 'Howell LLC'
Where Hospital = 'LLC Howell';

Update Healthcare
Set Hospital = 'Huang LLC'
Where Hospital = 'LLC Huang';

Update Healthcare
Set Hospital = 'Huff LLC'
Where Hospital = 'LLC Huff';

Update Healthcare
Set Hospital = 'Huffman LLC'
Where Hospital = 'LLC Huffman';

Update Healthcare
Set Hospital = 'Hughes LLC'
Where Hospital = 'LLC Hughes';

Update Healthcare
Set Hospital = 'Hunter LLC'
Where Hospital = 'LLC Hunter';

Update Healthcare
Set Hospital = 'Hurley LLC'
Where Hospital = 'LLC Hurley';

Update Healthcare
Set Hospital = 'Ingram LLC'
Where Hospital = 'LLC Ingram';

Update Healthcare
Set Hospital = 'Jackson LLC'
Where Hospital = 'LLC Jackson';

Update Healthcare
Set Hospital = 'Jarvis LLC'
Where Hospital = 'LLC Jarvis';

Update Healthcare
Set Hospital = 'Jenkins LLC'
Where Hospital = 'LLC Jenkins';

Update Healthcare
Set Hospital = 'Jennings LLC'
Where Hospital = 'LLC Jennings';

Update Healthcare
Set Hospital = 'Jensen LLC'
Where Hospital = 'LLC Jensen';

Update Healthcare
Set Hospital = 'Jimenez LLC'
Where Hospital = 'LLC Jimenez';

Update Healthcare
Set Hospital = 'Johns LLC'
Where Hospital = 'LLC Johns';

Update Healthcare
Set Hospital = 'Johnson LLC'
Where Hospital = 'LLC Johnson';

Update Healthcare
Set Hospital = 'Johnston LLC'
Where Hospital = 'LLC Johnston';

Update Healthcare
Set Hospital = 'Jones LLC'
Where Hospital = 'LLC Jones';

Update Healthcare
Set Hospital = 'Jordan LLC'
Where Hospital = 'LLC Jordan';

Update Healthcare
Set Hospital = 'Joseph LLC'
Where Hospital = 'LLC Joseph';

Update Healthcare
Set Hospital = 'Joyce LLC'
Where Hospital = 'LLC Joyce';

Update Healthcare
Set Hospital = 'Juarez LLC'
Where Hospital = 'LLC Juarez';

Update Healthcare
Set Hospital = 'Kaufman LLC'
Where Hospital = 'LLC Kaufman';

Update Healthcare
Set Hospital = 'Keith LLC'
Where Hospital = 'LLC Keith';

Update Healthcare
Set Hospital = 'Kelley LLC'
Where Hospital = 'LLC Kelley';

Update Healthcare
Set Hospital = 'Kelly LLC'
Where Hospital = 'LLC Kelly';

Update Healthcare
Set Hospital = 'Kerr LLC'
Where Hospital = 'LLC Kerr';

Update Healthcare
Set Hospital = 'Khan LLC'
Where Hospital = 'LLC Khan';

Update Healthcare
Set Hospital = 'King LLC'
Where Hospital = 'LLC King';

Update Healthcare
Set Hospital = 'Kirby LLC'
Where Hospital = 'LLC Kirby';

Update Healthcare
Set Hospital = 'Klein LLC'
Where Hospital = 'LLC Klein';

Update Healthcare
Set Hospital = 'Knight LLC'
Where Hospital = 'LLC Knight';

Update Healthcare
Set Hospital = 'Knox LLC'
Where Hospital = 'LLC Knox';

Update Healthcare
Set Hospital = 'Kramer LLC'
Where Hospital = 'LLC Kramer';

Update Healthcare
Set Hospital = 'Lam LLC'
Where Hospital = 'LLC Lam';

Update Healthcare
Set Hospital = 'Lane LLC'
Where Hospital = 'LLC Lane';

Update Healthcare
Set Hospital = 'Lara LLC'
Where Hospital = 'LLC Lara';

Update Healthcare
Set Hospital = 'Larson LLC'
Where Hospital = 'LLC Larson';

Update Healthcare
Set Hospital = 'Lawrence LLC'
Where Hospital = 'LLC Lawrence';

Update Healthcare
Set Hospital = 'Lawson LLC'
Where Hospital = 'LLC Lawson';

Update Healthcare
Set Hospital = 'Lee LLC'
Where Hospital = 'LLC Lee';

Update Healthcare
Set Hospital = 'Leon LLC'
Where Hospital = 'LLC Leon';

Update Healthcare
Set Hospital = 'Lester LLC'
Where Hospital = 'LLC Lester';

Update Healthcare
Set Hospital = 'Lewis LLC'
Where Hospital = 'LLC Lewis';

Update Healthcare
Set Hospital = 'Li LLC'
Where Hospital = 'LLC Li';

Update Healthcare
Set Hospital = 'Logan LLC'
Where Hospital = 'LLC Logan';

Update Healthcare
Set Hospital = 'Long LLC'
Where Hospital = 'LLC Long';

Update Healthcare
Set Hospital = 'Lopez LLC'
Where Hospital = 'LLC Lopez';

Update Healthcare
Set Hospital = 'Love LLC'
Where Hospital = 'LLC Love';

Update Healthcare
Set Hospital = 'Lowe LLC'
Where Hospital = 'LLC Lowe';

Update Healthcare
Set Hospital = 'Lucas LLC'
Where Hospital = 'LLC Lucas';

Update Healthcare
Set Hospital = 'Lynch LLC'
Where Hospital = 'LLC Lynch';

Update Healthcare
Set Hospital = 'Macdonald LLC'
Where Hospital = 'LLC Macdonald';

Update Healthcare
Set Hospital = 'Maddox LLC'
Where Hospital = 'LLC Maddox';

Update Healthcare
Set Hospital = 'Mahoney LLC'
Where Hospital = 'LLC Mahoney';

Update Healthcare
Set Hospital = 'Maldonado LLC'
Where Hospital = 'LLC Maldonado';

Update Healthcare
Set Hospital = 'Manning LLC'
Where Hospital = 'LLC Manning';

Update Healthcare
Set Hospital = 'Marshall LLC'
Where Hospital = 'LLC Marshall';

Update Healthcare
Set Hospital = 'Martin LLC'
Where Hospital = 'LLC Martin';

Update Healthcare
Set Hospital = 'Martinez LLC'
Where Hospital = 'LLC Martinez';

Update Healthcare
Set Hospital = 'Mason LLC'
Where Hospital = 'LLC Mason';

Update Healthcare
Set Hospital = 'Massey LLC'
Where Hospital = 'LLC Massey';

Update Healthcare
Set Hospital = 'Mata LLC'
Where Hospital = 'LLC Mata';

Update Healthcare
Set Hospital = 'Mathis LLC'
Where Hospital = 'LLC Mathis';

Update Healthcare
Set Hospital = 'Matthews LLC'
Where Hospital = 'LLC Matthews';

Update Healthcare
Set Hospital = 'Maxwell LLC'
Where Hospital = 'LLC Maxwell';

Update Healthcare
Set Hospital = 'May LLC'
Where Hospital = 'LLC May';

Update Healthcare
Set Hospital = 'Mayo LLC'
Where Hospital = 'LLC Mayo';

Update Healthcare
Set Hospital = 'Mccarthy LLC'
Where Hospital = 'LLC Mccarthy';

Update Healthcare
Set Hospital = 'Mccarty LLC'
Where Hospital = 'LLC Mccarty';

Update Healthcare
Set Hospital = 'Mcconnell LLC'
Where Hospital = 'LLC Mcconnell';

Update Healthcare
Set Hospital = 'Mccormick LLC'
Where Hospital = 'LLC Mccormick';

Update Healthcare
Set Hospital = 'Mccoy LLC'
Where Hospital = 'LLC Mccoy';

Update Healthcare
Set Hospital = 'Mccullough LLC'
Where Hospital = 'LLC Mccullough';

Update Healthcare
Set Hospital = 'Mcguire LLC'
Where Hospital = 'LLC Mcguire';

Update Healthcare
Set Hospital = 'Mckay LLC'
Where Hospital = 'LLC Mckay';

Update Healthcare
Set Hospital = 'Mckenzie LLC'
Where Hospital = 'LLC Mckenzie';

Update Healthcare
Set Hospital = 'Mckinney LLC'
Where Hospital = 'LLC Mckinney';

Update Healthcare
Set Hospital = 'Mcneil LLC'
Where Hospital = 'LLC Mcneil';

Update Healthcare
Set Hospital = 'Medina LLC'
Where Hospital = 'LLC Medina';

Update Healthcare
Set Hospital = 'Mendez LLC'
Where Hospital = 'LLC Mendez';

Update Healthcare
Set Hospital = 'Mendoza LLC'
Where Hospital = 'LLC Mendoza';

Update Healthcare
Set Hospital = 'Mercado LLC'
Where Hospital = 'LLC Mercado';

Update Healthcare
Set Hospital = 'Merritt LLC'
Where Hospital = 'LLC Merritt';

Update Healthcare
Set Hospital = 'Meyer LLC'
Where Hospital = 'LLC Meyer';

Update Healthcare
Set Hospital = 'Michael LLC'
Where Hospital = 'LLC Michael';

Update Healthcare
Set Hospital = 'Middleton LLC'
Where Hospital = 'LLC Middleton';

Update Healthcare
Set Hospital = 'Miles LLC'
Where Hospital = 'LLC Miles';

Update Healthcare
Set Hospital = 'Miller LLC'
Where Hospital = 'LLC Miller';

Update Healthcare
Set Hospital = 'Mills LLC'
Where Hospital = 'LLC Mills';

Update Healthcare
Set Hospital = 'Miranda LLC'
Where Hospital = 'LLC Miranda';

Update Healthcare
Set Hospital = 'Mitchell LLC'
Where Hospital = 'LLC Mitchell';

Update Healthcare
Set Hospital = 'Molina LLC'
Where Hospital = 'LLC Molina';

Update Healthcare
Set Hospital = 'Montoya LLC'
Where Hospital = 'LLC Montoya';

Update Healthcare
Set Hospital = 'Moon LLC'
Where Hospital = 'LLC Moon';

Update Healthcare
Set Hospital = 'Mooney LLC'
Where Hospital = 'LLC Mooney';

Update Healthcare
Set Hospital = 'Moore LLC'
Where Hospital = 'LLC Moore';

Update Healthcare
Set Hospital = 'Morales LLC'
Where Hospital = 'LLC Morales';

Update Healthcare
Set Hospital = 'Moran LLC'
Where Hospital = 'LLC Moran';

Update Healthcare
Set Hospital = 'Moreno LLC'
Where Hospital = 'LLC Moreno';

Update Healthcare
Set Hospital = 'Morgan LLC'
Where Hospital = 'LLC Morgan';

Update Healthcare
Set Hospital = 'Morris LLC'
Where Hospital = 'LLC Morris';

Update Healthcare
Set Hospital = 'Morrison LLC'
Where Hospital = 'LLC Morrison';

Update Healthcare
Set Hospital = 'Mullins LLC'
Where Hospital = 'LLC Mullins';

Update Healthcare
Set Hospital = 'Murphy LLC'
Where Hospital = 'LLC Murphy';

Update Healthcare
Set Hospital = 'Myers LLC'
Where Hospital = 'LLC Myers';

Update Healthcare
Set Hospital = 'Neal LLC'
Where Hospital = 'LLC Neal';

Update Healthcare
Set Hospital = 'Nelson LLC'
Where Hospital = 'LLC Nelson';

Update Healthcare
Set Hospital = 'Nguyen LLC'
Where Hospital = 'LLC Nguyen';

Update Healthcare
Set Hospital = 'Norman LLC'
Where Hospital = 'LLC Norman';

Update Healthcare
Set Hospital = 'Norris LLC'
Where Hospital = 'LLC Norris';

Update Healthcare
Set Hospital = 'Novak LLC'
Where Hospital = 'LLC Novak';

Update Healthcare
Set Hospital = 'Nunez LLC'
Where Hospital = 'LLC Nunez';

Update Healthcare
Set Hospital = 'Olsen LLC'
Where Hospital = 'LLC Olsen';

Update Healthcare
Set Hospital = 'Olson LLC'
Where Hospital = 'LLC Olson';

Update Healthcare
Set Hospital = 'Oneill LLC'
Where Hospital = 'LLC Oneill';

Update Healthcare
Set Hospital = 'Orozco LLC'
Where Hospital = 'LLC Orozco';

Update Healthcare
Set Hospital = 'Orr LLC'
Where Hospital = 'LLC Orr';

Update Healthcare
Set Hospital = 'Ortega LLC'
Where Hospital = 'LLC Ortega';

Update Healthcare
Set Hospital = 'Ortiz LLC'
Where Hospital = 'LLC Ortiz';

Update Healthcare
Set Hospital = 'Owen LLC'
Where Hospital = 'LLC Owen';

Update Healthcare
Set Hospital = 'Owens LLC'
Where Hospital = 'LLC Owens';

Update Healthcare
Set Hospital = 'Padilla LLC'
Where Hospital = 'LLC Padilla';

Update Healthcare
Set Hospital = 'Palmer LLC'
Where Hospital = 'LLC Palmer';

Update Healthcare
Set Hospital = 'Park LLC'
Where Hospital = 'LLC Park';

Update Healthcare
Set Hospital = 'Parks LLC'
Where Hospital = 'LLC Parks';

Update Healthcare
Set Hospital = 'Parrish LLC'
Where Hospital = 'LLC Parrish';

Update Healthcare
Set Hospital = 'Patel LLC'
Where Hospital = 'LLC Patel';

Update Healthcare
Set Hospital = 'Patrick LLC'
Where Hospital = 'LLC Patrick';

Update Healthcare
Set Hospital = 'Patterson LLC'
Where Hospital = 'LLC Patterson';

Update Healthcare
Set Hospital = 'Peck LLC'
Where Hospital = 'LLC Peck';

Update Healthcare
Set Hospital = 'Pena LLC'
Where Hospital = 'LLC Pena';

Update Healthcare
Set Hospital = 'Perez LLC'
Where Hospital = 'LLC Perez';

Update Healthcare
Set Hospital = 'Perry LLC'
Where Hospital = 'LLC Perry';

Update Healthcare
Set Hospital = 'Peters LLC'
Where Hospital = 'LLC Peters';

Update Healthcare
Set Hospital = 'Peterson LLC'
Where Hospital = 'LLC Peterson';

Update Healthcare
Set Hospital = 'Petty LLC'
Where Hospital = 'LLC Petty';

Update Healthcare
Set Hospital = 'Phelps LLC'
Where Hospital = 'LLC Phelps';

Update Healthcare
Set Hospital = 'Phillips LLC'
Where Hospital = 'LLC Phillips';

Update Healthcare
Set Hospital = 'Pineda LLC'
Where Hospital = 'LLC Pineda';

Update Healthcare
Set Hospital = 'Ponce LLC'
Where Hospital = 'LLC Ponce';

Update Healthcare
Set Hospital = 'Pope LLC'
Where Hospital = 'LLC Pope';

Update Healthcare
Set Hospital = 'Potter LLC'
Where Hospital = 'LLC Potter';

Update Healthcare
Set Hospital = 'Powell LLC'
Where Hospital = 'LLC Powell';

Update Healthcare
Set Hospital = 'Powers LLC'
Where Hospital = 'LLC Powers';

Update Healthcare
Set Hospital = 'Price LLC'
Where Hospital = 'LLC Price';

Update Healthcare
Set Hospital = 'Prince LLC'
Where Hospital = 'LLC Prince';

Update Healthcare
Set Hospital = 'Pruitt LLC'
Where Hospital = 'LLC Pruitt';

Update Healthcare
Set Hospital = 'Quinn LLC'
Where Hospital = 'LLC Quinn';

Update Healthcare
Set Hospital = 'Ramirez LLC'
Where Hospital = 'LLC Ramirez';

Update Healthcare
Set Hospital = 'Ramos LLC'
Where Hospital = 'LLC Ramos';

Update Healthcare
Set Hospital = 'Randall LLC'
Where Hospital = 'LLC Randall';

Update Healthcare
Set Hospital = 'Randolph LLC'
Where Hospital = 'LLC Randolph';

Update Healthcare
Set Hospital = 'Ray LLC'
Where Hospital = 'LLC Ray';

Update Healthcare
Set Hospital = 'Raymond LLC'
Where Hospital = 'LLC Raymond';

Update Healthcare
Set Hospital = 'Reed LLC'
Where Hospital = 'LLC Reed';

Update Healthcare
Set Hospital = 'Reese LLC'
Where Hospital = 'LLC Reese';

Update Healthcare
Set Hospital = 'Reeves LLC'
Where Hospital = 'LLC Reeves';

Update Healthcare
Set Hospital = 'Reyes LLC'
Where Hospital = 'LLC Reyes';

Update Healthcare
Set Hospital = 'Reynolds LLC'
Where Hospital = 'LLC Reynolds';

Update Healthcare
Set Hospital = 'Rhodes LLC'
Where Hospital = 'LLC Rhodes';

Update Healthcare
Set Hospital = 'Rice LLC'
Where Hospital = 'LLC Rice';

Update Healthcare
Set Hospital = 'Richard LLC'
Where Hospital = 'LLC Richard';

Update Healthcare
Set Hospital = 'Richards LLC'
Where Hospital = 'LLC Richards';

Update Healthcare
Set Hospital = 'Richardson LLC'
Where Hospital = 'LLC Richardson';

Update Healthcare
Set Hospital = 'Riddle LLC'
Where Hospital = 'LLC Riddle';

Update Healthcare
Set Hospital = 'Riggs LLC'
Where Hospital = 'LLC Riggs';

Update Healthcare
Set Hospital = 'Riley LLC'
Where Hospital = 'LLC Riley';

Update Healthcare
Set Hospital = 'Rivas LLC'
Where Hospital = 'LLC Rivas';

Update Healthcare
Set Hospital = 'Rivera LLC'
Where Hospital = 'LLC Rivera';

Update Healthcare
Set Hospital = 'Roberts LLC'
Where Hospital = 'LLC Roberts';

Update Healthcare
Set Hospital = 'Robertson LLC'
Where Hospital = 'LLC Robertson';

Update Healthcare
Set Hospital = 'Robinson LLC'
Where Hospital = 'LLC Robinson';

Update Healthcare
Set Hospital = 'Robles LLC'
Where Hospital = 'LLC Robles';

Update Healthcare
Set Hospital = 'Rocha LLC'
Where Hospital = 'LLC Rocha';

Update Healthcare
Set Hospital = 'Rodgers LLC'
Where Hospital = 'LLC Rodgers';

Update Healthcare
Set Hospital = 'Rodriguez LLC'
Where Hospital = 'LLC Rodriguez';

Update Healthcare
Set Hospital = 'Rogers LLC'
Where Hospital = 'LLC Rogers';

Update Healthcare
Set Hospital = 'Romero LLC'
Where Hospital = 'LLC Romero';

Update Healthcare
Set Hospital = 'Ross LLC'
Where Hospital = 'LLC Ross';

Update Healthcare
Set Hospital = 'Ryan LLC'
Where Hospital = 'LLC Ryan';

Update Healthcare
Set Hospital = 'Salas LLC'
Where Hospital = 'LLC Salas';

Update Healthcare
Set Hospital = 'Sanchez LLC'
Where Hospital = 'LLC Sanchez';

Update Healthcare
Set Hospital = 'Sanders LLC'
Where Hospital = 'LLC Sanders';

Update Healthcare
Set Hospital = 'Sandoval LLC'
Where Hospital = 'LLC Sandoval';

Update Healthcare
Set Hospital = 'Sanford LLC'
Where Hospital = 'LLC Sanford';

Update Healthcare
Set Hospital = 'Schaefer LLC'
Where Hospital = 'LLC Schaefer';

Update Healthcare
Set Hospital = 'Schmidt LLC'
Where Hospital = 'LLC Schmidt';

Update Healthcare
Set Hospital = 'Scott LLC'
Where Hospital = 'LLC Scott';

Update Healthcare
Set Hospital = 'Sellers LLC'
Where Hospital = 'LLC Sellers';

Update Healthcare
Set Hospital = 'Shah LLC'
Where Hospital = 'LLC Shah';

Update Healthcare
Set Hospital = 'Shaw LLC'
Where Hospital = 'LLC Shaw';

Update Healthcare
Set Hospital = 'Shelton LLC'
Where Hospital = 'LLC Shelton';

Update Healthcare
Set Hospital = 'Shepherd LLC'
Where Hospital = 'LLC Shepherd';

Update Healthcare
Set Hospital = 'Short LLC'
Where Hospital = 'LLC Short';

Update Healthcare
Set Hospital = 'Simpson LLC'
Where Hospital = 'LLC Simpson';

Update Healthcare
Set Hospital = 'Sims LLC'
Where Hospital = 'LLC Sims';

Update Healthcare
Set Hospital = 'Sloan LLC'
Where Hospital = 'LLC Sloan';

Update Healthcare
Set Hospital = 'Small LLC'
Where Hospital = 'LLC Small';

Update Healthcare
Set Hospital = 'Smith LLC'
Where Hospital = 'LLC Smith';

Update Healthcare
Set Hospital = 'Snyder LLC'
Where Hospital = 'LLC Snyder';

Update Healthcare
Set Hospital = 'Sosa LLC'
Where Hospital = 'LLC Sosa';

Update Healthcare
Set Hospital = 'Sparks LLC'
Where Hospital = 'LLC Sparks';

Update Healthcare
Set Hospital = 'Spears LLC'
Where Hospital = 'LLC Spears';

Update Healthcare
Set Hospital = 'Spence LLC'
Where Hospital = 'LLC Spence';

Update Healthcare
Set Hospital = 'Stanley LLC'
Where Hospital = 'LLC Stanley';

Update Healthcare
Set Hospital = 'Steele LLC'
Where Hospital = 'LLC Steele';

Update Healthcare
Set Hospital = 'Stevens LLC'
Where Hospital = 'LLC Stevens';

Update Healthcare
Set Hospital = 'Stewart LLC'
Where Hospital = 'LLC Stewart';

Update Healthcare
Set Hospital = 'Stokes LLC'
Where Hospital = 'LLC Stokes';

Update Healthcare
Set Hospital = 'Stone LLC'
Where Hospital = 'LLC Stone';

Update Healthcare
Set Hospital = 'Strickland LLC'
Where Hospital = 'LLC Strickland';

Update Healthcare
Set Hospital = 'Strong LLC'
Where Hospital = 'LLC Strong';

Update Healthcare
Set Hospital = 'Stuart LLC'
Where Hospital = 'LLC Stuart';

Update Healthcare
Set Hospital = 'Sullivan LLC'
Where Hospital = 'LLC Sullivan';

Update Healthcare
Set Hospital = 'Sutton LLC'
Where Hospital = 'LLC Sutton';

Update Healthcare
Set Hospital = 'Tate LLC'
Where Hospital = 'LLC Tate';

Update Healthcare
Set Hospital = 'Taylor LLC'
Where Hospital = 'LLC Taylor';

Update Healthcare
Set Hospital = 'Terry LLC'
Where Hospital = 'LLC Terry';

Update Healthcare
Set Hospital = 'Thomas LLC'
Where Hospital = 'LLC Thomas';

Update Healthcare
Set Hospital = 'Thompson LLC'
Where Hospital = 'LLC Thompson';

Update Healthcare
Set Hospital = 'Todd LLC'
Where Hospital = 'LLC Todd';

Update Healthcare
Set Hospital = 'Torres LLC'
Where Hospital = 'LLC Torres';

Update Healthcare
Set Hospital = 'Tran LLC'
Where Hospital = 'LLC Tran';

Update Healthcare
Set Hospital = 'Travis LLC'
Where Hospital = 'LLC Travis';

Update Healthcare
Set Hospital = 'Turner LLC'
Where Hospital = 'LLC Turner';

Update Healthcare
Set Hospital = 'Underwood LLC'
Where Hospital = 'LLC Underwood';

Update Healthcare
Set Hospital = 'Valencia LLC'
Where Hospital = 'LLC Valencia';

Update Healthcare
Set Hospital = 'Valentine LLC'
Where Hospital = 'LLC Valentine';

Update Healthcare
Set Hospital = 'Vang LLC'
Where Hospital = 'LLC Vang';

Update Healthcare
Set Hospital = 'Vasquez LLC'
Where Hospital = 'LLC Vasquez';

Update Healthcare
Set Hospital = 'Vazquez LLC'
Where Hospital = 'LLC Vazquez';

Update Healthcare
Set Hospital = 'Vega LLC'
Where Hospital = 'LLC Vega';

Update Healthcare
Set Hospital = 'Vincent LLC'
Where Hospital = 'LLC Vincent';

Update Healthcare
Set Hospital = 'Wade LLC'
Where Hospital = 'LLC Wade';

Update Healthcare
Set Hospital = 'Walker LLC'
Where Hospital = 'LLC Walker';

Update Healthcare
Set Hospital = 'Wallace LLC'
Where Hospital = 'LLC Wallace';

Update Healthcare
Set Hospital = 'Walter LLC'
Where Hospital = 'LLC Walter';

Update Healthcare
Set Hospital = 'Walters LLC'
Where Hospital = 'LLC Walters';

Update Healthcare
Set Hospital = 'Walton LLC'
Where Hospital = 'LLC Walton';

Update Healthcare
Set Hospital = 'Wang LLC'
Where Hospital = 'LLC Wang';

Update Healthcare
Set Hospital = 'Ward LLC'
Where Hospital = 'LLC Ward';

Update Healthcare
Set Hospital = 'Waters LLC'
Where Hospital = 'LLC Waters';

Update Healthcare
Set Hospital = 'Watkins LLC'
Where Hospital = 'LLC Watkins';

Update Healthcare
Set Hospital = 'Watson LLC'
Where Hospital = 'LLC Watson';

Update Healthcare
Set Hospital = 'Watts LLC'
Where Hospital = 'LLC Watts';

Update Healthcare
Set Hospital = 'Webb LLC'
Where Hospital = 'LLC Webb';

Update Healthcare
Set Hospital = 'Weber LLC'
Where Hospital = 'LLC Weber';

Update Healthcare
Set Hospital = 'Weiss LLC'
Where Hospital = 'LLC Weiss';

Update Healthcare
Set Hospital = 'Welch LLC'
Where Hospital = 'LLC Welch';

Update Healthcare
Set Hospital = 'Wells LLC'
Where Hospital = 'LLC Wells';

Update Healthcare
Set Hospital = 'West LLC'
Where Hospital = 'LLC West';

Update Healthcare
Set Hospital = 'Wheeler LLC'
Where Hospital = 'LLC Wheeler';

Update Healthcare
Set Hospital = 'Whitaker LLC'
Where Hospital = 'LLC Whitaker';

Update Healthcare
Set Hospital = 'White LLC'
Where Hospital = 'LLC White';

Update Healthcare
Set Hospital = 'Wilcox LLC'
Where Hospital = 'LLC Wilcox';

Update Healthcare
Set Hospital = 'Wilkerson LLC'
Where Hospital = 'LLC Wilkerson';

Update Healthcare
Set Hospital = 'Wilkins LLC'
Where Hospital = 'LLC Wilkins';

Update Healthcare
Set Hospital = 'Williams LLC'
Where Hospital = 'LLC Williams';

Update Healthcare
Set Hospital = 'Williamson LLC'
Where Hospital = 'LLC Williamson';

Update Healthcare
Set Hospital = 'Willis LLC'
Where Hospital = 'LLC Willis';

Update Healthcare
Set Hospital = 'Wilson LLC'
Where Hospital = 'LLC Wilson';

Update Healthcare
Set Hospital = 'Wise LLC'
Where Hospital = 'LLC Wise';

Update Healthcare
Set Hospital = 'Wolf LLC'
Where Hospital = 'LLC Wolf';

Update Healthcare
Set Hospital = 'Wolfe LLC'
Where Hospital = 'LLC Wolfe';

Update Healthcare
Set Hospital = 'Wood LLC'
Where Hospital = 'LLC Wood';

Update Healthcare
Set Hospital = 'Woods LLC'
Where Hospital = 'LLC Woods';

Update Healthcare
Set Hospital = 'Woodward LLC'
Where Hospital = 'LLC Woodward';

Update Healthcare
Set Hospital = 'Wright LLC'
Where Hospital = 'LLC Wright';

Update Healthcare
Set Hospital = 'York LLC'
Where Hospital = 'LLC York';

Update Healthcare
Set Hospital = 'Young LLC'
Where Hospital = 'LLC Young';

Update Healthcare
Set Hospital = 'Zavala LLC'
Where Hospital = 'LLC Zavala';

-- 5. Removing duplicates
With HealthCTE As (
	Select *, Row_Number()
          Over (Partition by
		  Patient_Name
	Order by Patient_Name) As Row_Num
From Healthcare)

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