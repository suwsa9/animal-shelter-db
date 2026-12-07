-- Drop all tables to reset --
DROP TABLE Shelter CASCADE CONSTRAINTS;
DROP TABLE Staff CASCADE CONSTRAINTS;
DROP TABLE Employee CASCADE CONSTRAINTS;
DROP TABLE Volunteer CASCADE CONSTRAINTS;
DROP TABLE PartneredVet CASCADE CONSTRAINTS;
DROP TABLE Foster CASCADE CONSTRAINTS;
DROP TABLE Animals CASCADE CONSTRAINTS;
DROP TABLE VetAppointment CASCADE CONSTRAINTS;
DROP TABLE Adopter CASCADE CONSTRAINTS;
DROP TABLE AdoptionApplication CASCADE CONSTRAINTS;

-- Create all tables --
CREATE TABLE Shelter
(
    ShelterPostalCode CHAR(6),
    ShelterAddress    VARCHAR(255),
    PhoneNumber       CHAR(10) NOT NULL,
    City              VARCHAR(100),
    Name              VARCHAR(100),
    PRIMARY KEY (ShelterPostalCode, ShelterAddress)
);

CREATE TABLE Staff
(
    StaffID           INT PRIMARY KEY,
    FirstName         VARCHAR(100) NOT NULL,
    LastName          VARCHAR(100) NOT NULL,
    StartDate         DATE,
    ShelterPostalCode CHAR(6)      NOT NULL,
    ShelterAddress    VARCHAR(255) NOT NULL,
    FOREIGN KEY (ShelterPostalCode, ShelterAddress)
        REFERENCES Shelter (ShelterPostalCode, ShelterAddress)
    -- ON DELETE CASCADE --
);

CREATE TABLE Employee
(
    StaffID INT            NOT NULL,
    Wage    FLOAT,
    SIN     CHAR(9) UNIQUE NOT NULL,
    PRIMARY KEY (StaffID),
    FOREIGN KEY (StaffID) REFERENCES Staff (StaffID)
    -- ON DELETE CASCADE --
);

CREATE TABLE Volunteer
(
    StaffID INT NOT NULL,
    Hours   INT,
    PRIMARY KEY (StaffID),
    FOREIGN KEY (StaffID) REFERENCES Staff (StaffID)
    -- ON DELETE CASCADE --
);

CREATE TABLE PartneredVet
(
    VetPostalCode CHAR(6),
    VetAddress    VARCHAR(255),
    Name          VARCHAR(100),
    Phone         CHAR(10) NOT NULL,
    PRIMARY KEY (VetPostalCode, VetAddress)
);

CREATE TABLE Foster
(
    FosterPostalCode  CHAR(6),
    FosterAddress     VARCHAR(255),
    FosterName        VARCHAR(100),
    PhoneNumber       CHAR(10),
    ShelterPostalCode CHAR(6)      NOT NULL,
    ShelterAddress    VARCHAR(255) NOT NULL,
    PRIMARY KEY (FosterPostalCode, FosterAddress, FosterName),
    FOREIGN KEY (ShelterPostalCode, ShelterAddress)
        REFERENCES Shelter (ShelterPostalCode, ShelterAddress)
    -- ON DELETE CASCADE --
);

CREATE TABLE Animals
(
    AnimalID          INT PRIMARY KEY,
    FosterPostalCode  CHAR(6),
    FosterAddress     VARCHAR(255),
    FosterName        VARCHAR(100),
    ShelterPostalCode CHAR(6)      NOT NULL,
    ShelterAddress    VARCHAR(255) NOT NULL,
    Name              VARCHAR(100),
    Species           VARCHAR(100) NOT NULL,
    FOREIGN KEY (FosterPostalCode, FosterAddress, FosterName)
        REFERENCES Foster (FosterPostalCode, FosterAddress, FosterName),
    -- ON DELETE CASCADE --
    FOREIGN KEY (ShelterPostalCode, ShelterAddress)
        REFERENCES Shelter (ShelterPostalCode, ShelterAddress)
    -- ON DELETE CASCADE --
);

CREATE TABLE VetAppointment
(
    AnimalID        INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    ShelterPostalCode CHAR(6),
    ShelterAddress    VARCHAR(255),
    VetPostalCode   CHAR(6),
    VetAddress      VARCHAR(255),
    PRIMARY KEY (AnimalID, AppointmentDate),
    FOREIGN KEY (AnimalID) REFERENCES Animals (AnimalID),
        -- ON DELETE CASCADE --
    FOREIGN KEY (ShelterPostalCode, ShelterAddress)
        REFERENCES Shelter (ShelterPostalCode, ShelterAddress),
    FOREIGN KEY (VetPostalCode, VetAddress)
        REFERENCES PartneredVet (VetPostalCode, VetAddress)
            ON DELETE SET NULL
);

CREATE TABLE Adopter
(
    AdopterPostalCode CHAR(6),
    AdopterAddress    VARCHAR(255),
    AdopterName       VARCHAR(100),
    PhoneNumber       CHAR(10) NOT NULL,
    PRIMARY KEY (AdopterPostalCode, AdopterAddress, AdopterName)
);

CREATE TABLE AdoptionApplication
(
    AdopterPostalCode CHAR(6)      NOT NULL,
    AdopterAddress    VARCHAR(255) NOT NULL,
    AdopterName       VARCHAR(100) NOT NULL,
    AnimalID          INT,
    ApplicationID     INT PRIMARY KEY,
    Status            CHAR(20),
    ApplicationDate   DATE,
    AdoptionFee       FLOAT,
    FOREIGN KEY (AdopterPostalCode, AdopterAddress, AdopterName)
        REFERENCES Adopter (AdopterPostalCode, AdopterAddress, AdopterName),
    -- ON DELETE CASCADE --
    FOREIGN KEY (AnimalID) REFERENCES Animals (AnimalID)
    -- ON DELETE CASCADE --
);

