CREATE TABLE Track(
TrackID varchar(10) NOT NULL,
TrackName varchar(50),
TotalTrain int,
PRIMARY KEY (TrackID)
);

CREATE TABLE Station(
StationID varchar(10) NOT NULL,
TrackID varchar(10),
StationName varchar(50),
PRIMARY KEY (StationID),
FOREIGN KEY (TrackID) REFERENCES Track(TrackID)
);


CREATE TABLE Train(
TrainID varchar(10) NOT NULL,
TrackID varchar(10),
TrainName varchar(50),
CapacitySeatBusiness int,
CapacitySeatEconomy int,
TotalSeatCapacity int,
PRIMARY KEY (TrainID),
FOREIGN KEY (TrackID) REFERENCES Track(TrackID)
);

CREATE TABLE Schedule(
ScheduleID varchar(10) NOT NULL,
TrainID varchar(10),
TravelDate date,
Departure varchar(40),
Destination varchar(40),
DepartureTime time,
DestinationTime time,
PRIMARY KEY (ScheduleID),
FOREIGN KEY (TrainID) REFERENCES Train(TrainID)
);

CREATE TABLE Customer(
CustomerID varchar(10) NOT NULL,
FirstName varchar(25),
LastName varchar(25),
PhoneNum varchar(20),
Email varchar(100),
DoorNum int,
Street varchar(50),
City varchar(50),
State varchar(50),
PostalCode varchar(10),
Country varchar(20),
PRIMARY KEY (CustomerID)
);

CREATE TABLE Reservation(
ReservationID varchar(10) NOT NULL,
CustomerID varchar(10),
ReserveDate date,
TravellingDate date,
DepartureState varchar(40),
DestinationState varchar(40),
TimeDeparture time,
TimeArrival time,
PRIMARY KEY (ReservationID),
FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Train_Reservation(
ReservationID varchar(10) NOT NULL,
TrainID varchar(10) NOT NULL,
BizSeatReserved int,
EcoSeatReserved int,
TotalCharges int,
PRIMARY KEY (ReservationID, TrainID),
FOREIGN KEY (ReservationID) REFERENCES Reservation(ReservationID),
FOREIGN KEY (TrainID) REFERENCES Train(TrainID)
)

CREATE TABLE Operator(
OperatorID varchar(10) NOT NULL,
oprFirstName varchar(25),
oprLastName varchar(25),
oprAge int,
oprYearExp int,
oprPosition varchar(20),
oprLeadHours int,
oprSalary int,
PRIMARY KEY (OperatorID)
);

CREATE TABLE Operator_Duty(
OperatorDutyID varchar(10) NOT NULL,
OperatorID varchar(10),
TrainID varchar(10),
oprWorkingDate date,
oprShiftRole varchar(20),
PRIMARY KEY (OperatorDutyID),
FOREIGN KEY (OperatorID) REFERENCES Operator(OperatorID),
FOREIGN KEY (TrainID) REFERENCES Train(TrainID)
);

CREATE TABLE Attendant(
AttendantID varchar(10) NOT NULL,
attFullName varchar(25),
attAddress varchar(100),
attPhoneNumber varchar(20),
attPosition varchar(20),
attSalary int,
PRIMARY KEY (AttendantID)
);

CREATE TABLE Attendant_Duty(
AttendantDutyID varchar(10) NOT NULL,
AttendantID varchar(10),
TrainID varchar(10),
attWorkingDate date,
attRole varchar(20),
PRIMARY KEY (AttendantDutyID),
FOREIGN KEY (AttendantID) REFERENCES Attendant(AttendantID),
FOREIGN KEY (TrainID) REFERENCES Train(TrainID)
);

INSERT INTO Track(TrackID, TrackName, TotalTrain)
VALUES('RT001','NothernTrack',8),
('RT002','Southern Track',5),
('RT003','East Coast Track',3);

INSERT INTO Station(StationID, TrackID, StationName)
VALUES('ST001', 'RT001', 'Perlis'),
('ST002', 'RT001', 'Kedah'),
('ST003', 'RT001', 'Pulau Pinang'),
('ST004', 'RT001', 'Perak'),
('ST005', 'RT001', 'Kuala Lumpur'),
('ST006', 'RT002', 'Kuala Lumpur'),
('ST007', 'RT002', 'Melaka'),
('ST008', 'RT002', 'Negeri Sembilan'),
('ST009', 'RT002', 'Johor'),
('ST010', 'RT003', 'Kuala Lumpur'),
('ST011', 'RT003', 'Pahang'),
('ST012', 'RT003', 'Terengganu'),
('ST013', 'RT003', 'Kelantan');

INSERT INTO Schedule(ScheduleID, TrainID, TravelDate, Departure, Destination, DepartureTime, DestinationTime)
VALUES('SCH001', 'TN006', '2024-07-18', 'Kuala Lumpur', 'Perak', '08:00:00', '10:00:00'),
('SCH002', 'TN001', '2024-07-21', 'Perlis', 'Pulau Pinang', '10:00:00', '12:00:00'),
('SCH003', 'TN002', '2024-07-21', 'Kedah', 'Kuala Lumpur', '06:00:00', '10:00:00'),
('SCH004', 'TN004', '2024-07-24', 'Pulau Pinang', 'Perak', '07:00:00', '09:00:00'),
('SCH005', 'TN003', '2024-07-26', 'Perlis', 'Kuala Lumpur', '07:00:00', '11:00:00'),
('SCH006', 'TN008', '2024-07-28', 'Kedah', 'Perlis', '08:00:00', '09:00:00'),
('SCH007', 'TS009', '2024-07-19', 'Kuala Lumpur', 'Johor', '08:30:00', '12:30:00'),
('SCH008', 'TS011', '2024-07-21', 'Negeri Sembilan', 'Melaka', '09:15:00', '10:45:00'),
('SCH009', 'TS013', '2024-07-23', 'Melaka', 'Kuala Lumpur', '07:00:00', '08:30:00'),
('SCH010', 'TS012', '2024-07-21', 'Johor', 'Negeri Sembilan', '06:00:00', '09:00:00'),
('SCH011', 'TS013', '2024-07-27', 'Kuala Lumpur', 'Melaka', '08:00:00', '09:30:00'),
('SCH012', 'TE016', '2024-07-29', 'Kelantan', 'Kuala Lumpur', '06:00:00', '10:00:00'),
('SCH013', 'TE015', '2024-07-30', 'Pahang', 'Terengganu', '08:00:00', '10:00:00'),
('SCH014', 'TE014', '2024-07-31', 'Terengganu', 'Kelantan', '07:00:00', '09:00:00'),
('SCH015', 'TN007', '2024-08-01', 'Kuala Lumpur', 'Pulau Pinang', '18:00:00', '22:00:00'),
('SCH016', 'TS012', '2024-08-02', 'Johor', 'Kuala Lumpur', '18:30:00', '22:30:00'),
('SCH017', 'TE016', '2024-08-03', 'Pahang', 'Terengganu', '15:00:00', '17:00:00'),
('SCH018', 'TN002', '2024-08-04', 'Kedah', 'Perlis', '18:00:00', '19:00:00'),
('SCH019', 'TS011', '2024-08-05', 'Negeri Sembilan', 'Johor', '20:30:00', '23:30:00'),
('SCH020', 'TE014', '2024-08-06', 'Kuala Lumpur', 'Terengganu', '17:00:00', '21:00:00');

INSERT INTO Train_Reservation(ReservationID,TrainID,BizSeatReserved,EcoSeatReserved,TotalCharges)
VALUES('RV001', 'TN001', 0, 1, 10),
('RV002', 'TN001', 0, 1, 10),
('RV003', 'TN001', 0, 1, 10),
('RV004', 'TN002', 1, 0, 30),
('RV005', 'TN002', 1, 0, 30),
('RV006', 'TN003', 1, 0, 30);

INSERT INTO Train(TrainID, TrackID, TrainName, CapacitySeatBusiness, CapacitySeatEconomy, TotalSeatCapacity)
VALUES('TN001', 'RT001', 'Pearl Express', 75, 252, 327),
('TN002', 'RT001', 'Langkawi Line', 90, 237, 327),
('TN003', 'RT001', 'Penang Pioneer', 65, 262, 327),
('TN004', 'RT001', 'Rimba Setar', 85, 242, 327),
('TN005', 'RT001', 'Ipoh Intercity', 70, 257, 327),
('TN006', 'RT001', 'Selangor Laluan', 95, 232, 327),
('TN007', 'RT001', 'Perak Penuju', 88, 239, 327),
('TN008', 'RT001', 'Butterworth Line', 78, 249, 327),
('TS009', 'RT002', 'KL Express', 82, 245, 327),
('TS010', 'RT002', 'Jonker Express', 92, 235, 327),
('TS011', 'RT002', 'N99 Transport', 73, 254, 327),
('TS012', 'RT002', 'Jolt Railway', 80, 247, 327),
('TS013', 'RT002', 'Brickfield Line', 77, 250, 327),
('TE014', 'RT003', 'TearBlue Metro', 80, 210, 290),
('TE015', 'RT003', 'Raub Laluan', 70, 220, 290),
('TE016', 'RT003', 'Kerabu Line', 75, 215, 290);

INSERT INTO Reservation(ReservationID, CustomerID, ReserveDate, TravellingDate, DepartureState, DestinationState, TimeDeparture, TimeArrival)
VALUES('RV001', 'CU001', '2024-07-11', '2024-07-18', 'Kuala Lumpur', 'Perak', '08:00', '10:00'),
('RV002', 'CU001', '2024-07-11', '2024-07-18', 'Kuala Lumpur', 'Perak', '08:00', '10:00'),
('RV003', 'CU001', '2024-07-11', '2024-07-18', 'Kuala Lumpur', 'Perak', '08:00', '10:00'),
('RV004', 'CU002', '2024-07-20', '2024-07-27', 'Kuala Lumpur', 'Melaka', '08:00', '09:30'),
('RV005', 'CU005', '2024-07-27', '2024-08-03', 'Pahang', 'Terengganu', '15:00', '17:00'),
('RV006', 'CU005', '2024-07-27', '2024-08-03', 'Pahang', 'Terengganu', '15:00', '17:00');

INSERT INTO Customer(CustomerID,FirstName,LastName,PhoneNum,Email,DoorNum,Street,City,State,PostalCode,Country)
VALUES('CU001', 'John', 'Smith', '60123456789', 'john.smith@gmail.com', 17, 'Jalan Ampang', 'Kuala Lumpur', 'Kuala Lumpur', '50450', 'Malaysia'),
('CU002', 'Alice', 'Brown', '60198765432', 'alice.brown@yahoo.com', 8, 'Lorong Bukit Pantai', 'Kuala Lumpur', 'Kuala Lumpur', '59100', 'Malaysia'),
('CU003', 'Michael', 'Johnson', '60123451234', 'michael.j@hotmail.com', 23, 'Jalan Tanjung Tokong', 'Georgetown', 'Pulau Pinang', '10470', 'Malaysia'),
('CU004', 'Sarah', 'Connor', '60198761234', 'sarah.ammer@hotmail.com', 56, 'Jalan Kebun Bunga', 'Ipoh', 'Perak', '30100', 'Malaysia'),
('CU005', 'David', 'Lee', '60123451235', 'david.lee@outlook.com', 41, 'Jalan Sultan Ahmad Shah', 'Kuantan', 'Pahang', '25000', 'Malaysia'),
('CU006', 'Emma', 'Wilson', '60198761235', 'emma.wilson@gmail.com', 39, 'Jalan Mersing', 'Johor Bahru', 'Johor', '80100', 'Malaysia'),
('CU007', 'Daniel', 'Clark', '60123451236', 'daniel.clark@gmail.com', 12, 'Jalan Sultan Ismail', 'Kuala Terengganu', 'Terengganu', '20100', 'Malaysia'),
('CU008', 'Olivia', 'Martinez', '60198761236', 'olivia.m@gmail.com', 7, 'Jalan Sultan Zainal Abidin', 'Kota Bharu', 'Kelantan', '15000', 'Malaysia'),
('CU009', 'James', 'Davis', '60123451237', 'james.d@yahoo.com', 16, 'Jalan Raja Musa Aziz', 'Ipoh', 'Perak', '30300', 'Malaysia'),
('CU010', 'Sophia', 'Rodriguez', '60198761237', 'sophia.r@yahoo.com', 27, 'Jalan Dato’ Wong Ah Jang', 'Kuantan', 'Pahang', '25100', 'Malaysia'),
('CU011', 'William', 'Garcia', '60123451238', 'william.g@hotmail.com', 3, 'Jalan Sungai Ujong', 'Seremban', 'Negeri Sembilan', '70200', 'Malaysia'),
('CU012', 'Ava', 'Martinez', '60198761238', 'ava.martinez@outlook.com', 14, 'Jalan Tun Razak', 'Melaka', 'Melaka', '75000', 'Malaysia'),
('CU013', 'Alexander', 'Taylor', '60123451239', 'alex.taylor@yahoo.com', 32, 'Jalan Stesen Sentral', 'Kuala Lumpur', 'Kuala Lumpur', '50470', 'Malaysia'),
('CU014', 'Mia', 'Hernandez', '60198761239', 'mia.h@gmail.com', 25, 'Jalan Kota Kinabalu', 'Kota Kinabalu', 'Sabah', '88300', 'Malaysia'),
('CU015', 'Benjamin', 'White', '60123451240', 'ben.white@yahoo.com', 19, 'Jalan Simpang Tiga', 'Kuching', 'Sarawak', '93350', 'Malaysia');

INSERT INTO Operator(OperatorID,oprFirstName,oprLastName,oprAge,oprYearExp,oprPosition,oprLeadHours,oprSalary)
VALUES('OPR001', 'Muhammad', 'Ammer', 28, 1, 'Junior', 2000, 3300),
('OPR002', 'Wei Cheng', 'Lim', 34, 10, 'Senior', 32000, 9000),
('OPR003', 'Arul', 'Prakash', 41, 6, 'Senior', 25000, 8200),
('OPR004', 'Siti', 'Nurhaliza', 26, 5, 'Senior', 22000, 6800),
('OPR005', 'Siew Ling', 'Tan', 30, 7, 'Senior', 29000, 8500),
('OPR006', 'Harith', 'Iskandar', 36, 2, 'Junior', 9500, 4500),
('OPR007', 'Tharani', 'Ramasamy', 21, 1, 'Junior', 500, 2000),
('OPR008', 'Kar Wai', 'Wong', 45, 8, 'Senior', 29000, 8700),
('OPR009', 'Sharmila', 'Devi', 33, 5, 'Senior', 24000, 7100),
('OPR010', 'Rosli', 'Ahmad', 38, 3, 'Junior', 18500, 5400);

INSERT INTO Operator_Duty(OperatorDutyID, OperatorID, TrainID, oprWorkingDate, oprShiftRole) 
VALUES('OD001', 'OPR002', 'TN006', '2024-07-18', 'Captain'),
('OD002', 'OPR001', 'TN006', '2024-07-18', 'Co-Captain'),
('OD003', 'OPR004', 'TN003', '2024-07-26', 'Captain'),
('OD004', 'OPR006', 'TN003', '2024-07-26', 'Co-Captain'),
('OD005', 'OPR009', 'TE015', '2024-07-30', 'Captain'),
('OD006', 'OPR010', 'TE015', '2024-07-30', 'Co-Captain');

INSERT INTO Attendant(AttendantID, attFullName, attAddress, attPhoneNumber, attPosition, attSalary)
VALUES('ATT001', 'Nur Aisyah', '23, Jalan Tun Razak, Kuala Lumpur, 50400, Malaysia', '601234568888', 'Junior', 1200),
('ATT002', 'Li Wei Chong', '45, Jalan Telawi, Bangsar, Kuala Lumpur, 59100, Malaysia', '601623456789', 'Senior', 2000),
('ATT003', 'Rajesh Kumar', '89, Lorong Bukit Pantai, Georgetown, Pulau Pinang, 10350, Malaysia', '601712345678', 'Junior', 1500),
('ATT004', 'Farah Nadia', '3, Jalan Raja Dihilir, Ipoh, Perak, 31400, Malaysia', '601987654321', 'Senior', 2500),
('ATT005', 'Kai Wen Lim', '4, Jalan Tanjung Tokong, Melaka, Melaka, 75050, Malaysia', '601122334455', 'Junior', 1300),
('ATT006', 'Aminah Ismail', '97, Jalan Kebun Bunga, Kuantan, Pahang, 25300, Malaysia', '601844336655', 'Senior', 2100),
('ATT007', 'Mei Ling Tan', '35, Jalan Wong Ah Fook, Johor Bahru, Johor, 80000, Malaysia', '601433669900', 'Junior', 1600),
('ATT008', 'Mohammed Faizal', '26, Jalan Sultan Zainal Abidin, Kota Bharu, Kelantan, 15000, Malaysia', '601055990099', 'Senior', 2200),
('ATT009', 'Samantha Lee', '59, Jalan Sultan Ismail, Kuala Terengganu, Terengganu, 20100, Malaysia', '601543895705', 'Junior', 1700),
('ATT010', 'Siva Subramaniam', '64, Jalan Simpang Tiga, Kuching, Sarawak, 93350, Malaysia', '601888554377', 'Senior', 2300);

INSERT INTO Attendant_Duty(AttendantDutyID, AttendantID, TrainID, attWorkingDate, attRole)
VALUES('AD001', 'ATT001', 'TN006', '2024-07-18', 'Couch 1'),
('AD002', 'ATT002', 'TN006', '2024-07-18', 'Couch 2'),
('AD003', 'ATT003', 'TN006', '2024-07-18', 'Couch 3'),
('AD004', 'ATT004', 'TE015', '2024-07-30', 'Couch 1'),
('AD005', 'ATT005', 'TE015', '2024-07-30', 'Couch 2'),
('AD006', 'ATT006', 'TE015', '2024-07-30', 'Couch 3');

SELECT * FROM Track;

SELECT * FROM Station;

SELECT * FROM Train;

SELECT * FROM Schedule;

SELECT * FROM Customer;

SELECT * FROM Reservation;

SELECT * FROM Train_Reservation;

SELECT * FROM Operator;

SELECT * FROM Operator_Duty;

SELECT * FROM Attendant;

SELECT * FROM Attendant_Duty;