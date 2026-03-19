CREATE TABLE [dbo].[Member]
(
	FirstName VARCHAR (20) NOT NULL,
	SurName  VARCHAR(30) NOT NULL,
	PhoneNumber  VARCHAR (11) NOT NULL PRIMARY KEY,
	[Address]  VARCHAR(50) NOT NULL,
	City  VARCHAR (30) NOT NULL,
	Mail  VARCHAR(50) NOT NULL,
	TheMemberType  VARCHAR(20)
		CONSTRAINT TheMemberType CHECK (TheMemberType in ('Junior', 'Adult', 'Senior') OR TheMemberType IS NULL),
	TheMemberRole VARCHAR(20) NOT NULL
		CONSTRAINT TheMemberRole CHECK (TheMemberRole in ('Admin', 'Member', 'Chairman') OR TheMemberRole IS NULL), 
	Id int NOT NULL, 
	MemberImage  VARCHAR(50) NOT NULL
)


CREATE TABLE [dbo].[Boat]
(
TheBoatType VARCHAR(50)
	CONSTRAINT TheBoatType CHECK (TheBoatType in ('TERA', 'FEVA', 'LASERJOLLE','EUROPAJOLLE','SNIPEJOLLE','WAYFARER', 'LYNÆS') OR TheBoatType IS NULL),
Model VARCHAR(50) NOT NULL,
SailNumber VARCHAR(50) NOT NULL PRIMARY KEY,
EngineInfo VARCHAR(50) NOT NULL,
Draft int NOT NULL,
Width int NOT NULL,
[Length] int NOT NULL,
YearOfConstruction VARCHAR(50) NOT NULL,
Id INT NOT NULL,
);

CREATE TABLE [dbo].[Booking]
(
	[Id] INT NOT NULL PRIMARY KEY,
	[StartDate] DATE NOT NULL,
	[EndDate] DATE NOT NULL,
	[IsActive] BIT NOT NULL,
	[SailCompleted] BIT NOT NULL,
	[Destination] VARCHAR(100) NOT NULL,
	PhoneNumber  VARCHAR(11) NOT NULL,
	SailNumber VARCHAR(50) NOT NULL
	FOREIGN KEY (PhoneNumber) REFERENCES [dbo].[Member](PhoneNumber),
    FOREIGN KEY (SailNumber) REFERENCES Boat(SailNumber)
);

--basis/misc
SELECT * FROM Member
SELECT * FROM Boat
SELECT * FROM Booking

DELETE FROM Member 
WHERE Id=1

-- --Insert
INSERT INTO Member (FirstName, SurName, PhoneNumber, [Address], City, Mail, TheMemberType, TheMemberRole, Id, MemberImage)
VALUES ('Poul', 'Poulsen', 87654321, 'Poulvej 5', 'Poulløse','Poul.Poulsen@Gmail.com','Adult', 'Member', 1, '' );

INSERT INTO Boat (TheBoatType, Model, SailNumber, EngineInfo, Draft, Width, [Length], YearOfConstruction, Id)
VALUES ('TERA', '2000', '291-128', 'slow', 7, 4, 8, '1268', 1);

INSERT INTO Booking (Id, StartDate, EndDate, IsActive, SailCompleted, Destination, PhoneNumber, SailNumber)
VALUES (1, '2014-7-19','2014-7-21', 0, 1, 'Hillerød', 12345678, '291-128');

--Update Member
UPDATE member
SET Mail = 'example5@gmail.com', PhoneNumber = 12345678
WHERE Id = 1;

--Delete Booking
DELETE FROM Booking 
WHERE Id=1

--Select Member(s)
SELECT * FROM Member

--Select (JOIN) Booking & Boat

--Select (filter) Member
SELECT * FROM Member
WHERE TheMemberType='Junior';


--Select (søgning) Member
SELECT * FROM Member
Where FirstName like '%Po%';

SELECT * FROM Member
Where SurName like '%lsen%';

SELECT * FROM Member
Where PhoneNumber like '%3456%';

--Aggregate booking per båd
SELECT count (*) Bookings
FROM Booking
GROUP BY Id

--"Now" Aktive Bookings 
SELECT count(*) ActiveBookings
FROM Booking
WHERE CURRENT_TIMESTAMP BETWEEN StartDate AND EndDate;
