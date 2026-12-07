-- Insertions for Shelter --
INSERT INTO Shelter(ShelterPostalCode, ShelterAddress, PhoneNumber, City, Name)
VALUES ('A1B2C3', '123 Main St', '6045555555', 'Vancouver', 'Big Shelter');

INSERT INTO Shelter(ShelterPostalCode, ShelterAddress, PhoneNumber, City, Name)
VALUES ('V3H4E2', '2565 Barnet Highway', '6048797343', 'Coquitlam', 'Tri-Cities Shelter');

INSERT INTO Shelter(ShelterPostalCode, ShelterAddress, PhoneNumber, City, Name)
VALUES ('V3M5K3', '420 Boyne St', '6045192008', 'New Westminster', 'NW Animal Shelter');

INSERT INTO Shelter(ShelterPostalCode, ShelterAddress, PhoneNumber, City, Name)
VALUES ('V6V1V5', '3380 No 6 Rd', '6042753256', 'Richmond', 'Animal Adoption Centre');

INSERT INTO Shelter(ShelterPostalCode, ShelterAddress, PhoneNumber, City, Name)
VALUES ('A0C9L2', '1555 Water St', '6043121009', 'Vancouver', 'Adopt & Care Shelter');

COMMIT;

-- Insertions for Staff --
INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (1, 'John', 'Smith', DATE '2024-01-01', 'A1B2C3', '123 Main St');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (5, 'Steve', 'White', DATE '2023-03-12', 'A1B2C3', '123 Main St');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (23, 'Jane', 'Doe', DATE '2022-02-02', 'V6V1V5', '3380 No 6 Rd');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (42, 'Megan', 'Carsons', DATE '2023-12-08', 'V3H4E2', '2565 Barnet Highway');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (55, 'Peter', 'Phillips', DATE '2022-09-09', 'A0C9L2', '1555 Water St');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (101, 'Emily', 'Rodriguez', DATE '2024-02-15', 'A1B2C3', '123 Main St');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (102, 'David', 'Kim', DATE '2023-11-20', 'V3H4E2', '2565 Barnet Highway');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (103, 'Sarah', 'Thompson', DATE '2022-07-05', 'V6V1V5', '3380 No 6 Rd');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (104, 'Michael', 'Chen', DATE '2023-09-01', 'V3M5K3', '420 Boyne St');

INSERT INTO Staff(StaffID, FirstName, LastName, StartDate, ShelterPostalCode, ShelterAddress)
VALUES (105, 'Jessica', 'Martinez', DATE '2024-01-10', 'A0C9L2', '1555 Water St');

COMMIT;

-- Insertions for Employee --
INSERT INTO Employee(StaffID, Wage, SIN)
VALUES (1, 50000.00, '123456789');

INSERT INTO Employee(StaffID, Wage, SIN)
VALUES (5, 50000.00, '136019040');

INSERT INTO Employee(StaffID, Wage, SIN)
VALUES (23, 58500.00, '243464342');

INSERT INTO Employee(StaffID, Wage, SIN)
VALUES (42, 52000.00, '567891234');

INSERT INTO Employee(StaffID, Wage, SIN)
VALUES (55, 40000.00, '987654321');

COMMIT;

-- Insertions for Volunteer --
INSERT INTO Volunteer(StaffID, Hours)
VALUES (101, 35);

INSERT INTO Volunteer(StaffID, Hours)
VALUES (102, 42);

INSERT INTO Volunteer(StaffID, Hours)
VALUES (103, 28);

INSERT INTO Volunteer(StaffID, Hours)
VALUES (104, 61);

INSERT INTO Volunteer(StaffID, Hours)
VALUES (105, 19);

COMMIT;

-- Insertions for Foster --
INSERT INTO Foster(FosterPostalCode, FosterAddress, FosterName, PhoneNumber, ShelterPostalCode, ShelterAddress)
VALUES ('V5K0A1', '5678 88 Ave', 'John Doe', '6041234567', 'A1B2C3', '123 Main St');

INSERT INTO Foster(FosterPostalCode, FosterAddress, FosterName, PhoneNumber, ShelterPostalCode, ShelterAddress)
VALUES ('V6B1R2', '4567 21st Ln', 'John Smith', '6042345678', 'A1B2C3', '123 Main St');

INSERT INTO Foster(FosterPostalCode, FosterAddress, FosterName, PhoneNumber, ShelterPostalCode, ShelterAddress)
VALUES ('V5N4C3', '43 Earth St', 'Emma Brown', '6043456789', 'V3H4E2', '2565 Barnet Highway');

INSERT INTO Foster(FosterPostalCode, FosterAddress, FosterName, PhoneNumber, ShelterPostalCode, ShelterAddress)
VALUES ('V7Y1G5', '67 North Road', 'Michael Davis', '6044567890', 'V3H4E2', '2565 Barnet Highway');

INSERT INTO Foster(FosterPostalCode, FosterAddress, FosterName, PhoneNumber, ShelterPostalCode, ShelterAddress)
VALUES ('V6E2K3', '403 Veterinary Ave', 'Sophia Wilson', '6045678901', 'V3H4E2', '2565 Barnet Highway');

COMMIT;

-- Insertions for PartneredVet --
INSERT INTO PartneredVet(VetPostalCode, VetAddress, Name, Phone)
VALUES ('B2C3D4', '403 Veterinary Ave', 'Vancouver General Animal Hospital', '6042223333');

INSERT INTO PartneredVet(VetPostalCode, VetAddress, Name, Phone)
VALUES ('V3T0W0', '91 Franklin St', 'AniCare Veterinary Services', '6043210123');

INSERT INTO PartneredVet(VetPostalCode, VetAddress, Name, Phone)
VALUES ('V6P2N1', '1338 Buffalo Blvd', 'Dog Days Animal Clinic', '6047771010');

INSERT INTO PartneredVet(VetPostalCode, VetAddress, Name, Phone)
VALUES ('H1P4A7', '43 Earth St', 'Tri-Cities Pet Care Center', '2360312355');

INSERT INTO PartneredVet(VetPostalCode, VetAddress, Name, Phone)
VALUES ('A2G1K9', '67 North Road', 'All-Animal Central Clinic', '6046788261');

COMMIT;

-- Insertions for Animal --
INSERT INTO Animals(AnimalID, FosterPostalCode, FosterAddress, FosterName, ShelterPostalCode, ShelterAddress, Name, Species)
VALUES (1, null, null, null, 'A1B2C3', '123 Main St', 'Buddy', 'Dog');

INSERT INTO Animals(AnimalID, FosterPostalCode, FosterAddress, FosterName, ShelterPostalCode, ShelterAddress, Name, Species)
VALUES (2, 'V6B1R2', '4567 21st Ln',  'John Smith', 'V3H4E2', '2565 Barnet Highway', 'Rusty', 'Cat');

INSERT INTO Animals(AnimalID, FosterPostalCode, FosterAddress, FosterName, ShelterPostalCode, ShelterAddress, Name, Species)
VALUES (3, null, null, null, 'V3M5K3', '420 Boyne St', 'Bubbles', 'Fish');

INSERT INTO Animals(AnimalID, FosterPostalCode, FosterAddress, FosterName, ShelterPostalCode, ShelterAddress, Name, Species)
VALUES (5, null, null, null, 'V6V1V5', '3380 No 6 Rd', 'Jimmy', 'Bird');

INSERT INTO Animals(AnimalID, FosterPostalCode, FosterAddress, FosterName, ShelterPostalCode, ShelterAddress, Name, Species)
VALUES (7,'V6E2K3', '67 North Road', 'Sophia Wilson', 'A0C9L2', '1555 Water St', 'Charles', 'Dog');

INSERT INTO Animals(AnimalID, FosterPostalCode, FosterAddress, FosterName, ShelterPostalCode, ShelterAddress, Name, Species)
VALUES (8, null, null, null, 'A0C9L2', '1555 Water St', 'Ghost', 'Cat');

COMMIT;

-- Insertions for VetAppointment --
INSERT INTO VetAppointment (AnimalID, AppointmentDate, ShelterPostalCode, ShelterAddress, VetPostalCode, VetAddress)
VALUES (1, TO_DATE('2024-10-20 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'A1B2C3', '123 Main St', 'A2G1K9', '67 North Road');

INSERT INTO VetAppointment (AnimalID, AppointmentDate, ShelterPostalCode, ShelterAddress, VetPostalCode, VetAddress)
VALUES (2, TO_DATE('2024-10-21 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'A1B2C3', '123 Main St', 'A2G1K9', '67 North Road');

INSERT INTO VetAppointment (AnimalID, AppointmentDate, ShelterPostalCode, ShelterAddress, VetPostalCode, VetAddress)
VALUES (3, TO_DATE('2024-10-22 09:15:00', 'YYYY-MM-DD HH24:MI:SS'), 'V3M5K3', '420 Boyne St', 'V3T0W0', '91 Franklin St');

INSERT INTO VetAppointment (AnimalID, AppointmentDate, ShelterPostalCode, ShelterAddress, VetPostalCode, VetAddress)
VALUES (5, TO_DATE('2024-10-23 14:45:00', 'YYYY-MM-DD HH24:MI:SS'), 'V3M5K3', '420 Boyne St','V3T0W0', '91 Franklin St');

INSERT INTO VetAppointment (AnimalID, AppointmentDate, ShelterPostalCode, ShelterAddress, VetPostalCode, VetAddress)
VALUES (7, TO_DATE('2024-10-24 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'A1B2C3', '123 Main St','B2C3D4', '403 Veterinary Ave');

COMMIT;

-- Insertions for Adopter --
INSERT INTO Adopter (AdopterPostalCode, AdopterAddress, AdopterName, PhoneNumber)
VALUES ('V5K0A1', '2011 8th St', 'Alice Johnson', '6041234567');

INSERT INTO Adopter (AdopterPostalCode, AdopterAddress, AdopterName, PhoneNumber)
VALUES ('V6B1R2', '5869 Alberta Dr', 'John Smith', '6042345678');

INSERT INTO Adopter (AdopterPostalCode, AdopterAddress, AdopterName, PhoneNumber)
VALUES ('V5N4C3', '3243BC Rd', 'Emma Brown', '6043456789');

INSERT INTO Adopter (AdopterPostalCode, AdopterAddress, AdopterName, PhoneNumber)
VALUES ('V7Y1G5', '4567 21st Ln', 'Michael Davis', '6044567890');

INSERT INTO Adopter (AdopterPostalCode, AdopterAddress, AdopterName, PhoneNumber)
VALUES ('V6E2K3', '5678 88 Ave', 'Sophia Wilson', '6045678901');

COMMIT;

-- Insertions for AdoptionApplication --
INSERT INTO AdoptionApplication (AdopterPostalCode, AdopterAddress, AdopterName, AnimalID, ApplicationID, Status, ApplicationDate, AdoptionFee)
VALUES ('V5K0A1', '2011 8th St', 'Alice Johnson', 1, 1, 'Pending', DATE '2024-10-15', 150.00);

INSERT INTO AdoptionApplication (AdopterPostalCode, AdopterAddress, AdopterName, AnimalID, ApplicationID, Status, ApplicationDate, AdoptionFee)
VALUES ('V6B1R2', '5869 Alberta Dr', 'John Smith', 2, 2, 'Approved', DATE '2024-10-14', 200.00);

INSERT INTO AdoptionApplication (AdopterPostalCode, AdopterAddress, AdopterName, AnimalID, ApplicationID, Status, ApplicationDate, AdoptionFee)
VALUES ('V5N4C3', '3243BC Rd', 'Emma Brown', 3, 3, 'Pending', DATE '2024-10-13', 175.00);

INSERT INTO AdoptionApplication (AdopterPostalCode, AdopterAddress, AdopterName, AnimalID, ApplicationID, Status, ApplicationDate, AdoptionFee)
VALUES ('V7Y1G5', '4567 21st Ln', 'Michael Davis', 5, 4, 'Rejected', DATE '2024-10-12', 0.00);

INSERT INTO AdoptionApplication (AdopterPostalCode, AdopterAddress, AdopterName, AnimalID, ApplicationID, Status, ApplicationDate, AdoptionFee)
VALUES ('V6E2K3', '5678 88 Ave', 'Sophia Wilson', 7, 5, 'Approved', DATE '2024-10-11', 225.00);

COMMIT;