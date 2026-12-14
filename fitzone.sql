CREATE DATABASE FitZone;
USE FitZone;

CREATE TABLE StaffMember (
    StaffID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE Member (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    RegisteredByStaffID INT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    JoinDate DATE,
    DateOfBirth DATE,
    Status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (RegisteredByStaffID)
    REFERENCES StaffMember(StaffID)
);

CREATE TABLE MembershipPlan (
    PlanID INT PRIMARY KEY AUTO_INCREMENT,
    PlanName VARCHAR(100),
    DurationMonths INT,
    Price DECIMAL(10,2),
    Description VARCHAR(500),
    IsActive BOOLEAN DEFAULT TRUE
);

CREATE TABLE Subscription (
    SubscriptionID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    PlanID INT,
    StartDate DATE,
    EndDate DATE,
    Status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (PlanID) REFERENCES MembershipPlan(PlanID)
);

CREATE TABLE Trainer (
    TrainerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Specialization VARCHAR(100),
    Status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE TrainingSession (
    SessionID INT PRIMARY KEY AUTO_INCREMENT,
    TrainerID INT,
    SessionName VARCHAR(120),
    SessionDateTime DATETIME,
    DurationMinutes INT,
    Capacity INT,
    SessionType VARCHAR(50),
    FOREIGN KEY (TrainerID) REFERENCES Trainer(TrainerID)
);

CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    SessionID INT,
    AttendanceStatus VARCHAR(20),
    CheckInTime DATETIME,
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (SessionID) REFERENCES TrainingSession(SessionID)
);

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    SubscriptionID INT,
    Amount DECIMAL(10,2),
    PaymentDate DATETIME,
    PaymentMethod VARCHAR(20),
    PaymentStatus VARCHAR(20),
    TransactionReference VARCHAR(100),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (SubscriptionID)
    REFERENCES Subscription(SubscriptionID)
);

CREATE TABLE TrainerAssignment (
    AssignmentID INT PRIMARY KEY AUTO_INCREMENT,
    TrainerID INT,
    MemberID INT,
    StartDate DATE,
    EndDate DATE,
    Purpose VARCHAR(150),
    FOREIGN KEY (TrainerID) REFERENCES Trainer(TrainerID),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);

CREATE TABLE FitnessAssessment (
    AssessmentID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    TrainerID INT,
    AssessmentDate DATE,
    WeightKg DECIMAL(5,2),
    BodyFatPercent DECIMAL(5,2),
    Notes TEXT,
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (TrainerID) REFERENCES Trainer(TrainerID)
);

CREATE TABLE GymEquipment (
    EquipmentID INT PRIMARY KEY AUTO_INCREMENT,
    EquipmentName VARCHAR(120),
    PurchaseDate DATE,
    ConditionStatus VARCHAR(20),
    Location VARCHAR(100)
);

CREATE TABLE MaintenanceRecord (
    MaintenanceID INT PRIMARY KEY AUTO_INCREMENT,
    EquipmentID INT,
    StaffID INT,
    MaintenanceDate DATE,
    Description VARCHAR(500),
    Cost DECIMAL(10,2),
    FOREIGN KEY (EquipmentID) REFERENCES GymEquipment(EquipmentID),
    FOREIGN KEY (StaffID) REFERENCES StaffMember(StaffID)
);

CREATE TABLE SessionEquipment (
    SessionID INT,
    EquipmentID INT,
    QuantityRequired INT,
    PRIMARY KEY (SessionID, EquipmentID),
    FOREIGN KEY (SessionID) REFERENCES TrainingSession(SessionID),
    FOREIGN KEY (EquipmentID) REFERENCES GymEquipment(EquipmentID)
);
