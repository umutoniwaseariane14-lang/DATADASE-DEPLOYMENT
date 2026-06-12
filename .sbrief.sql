-- ============================================================================
-- GO WILD WILDLIFE PARK DATABASE
-- Complete SQLite Database
-- Run this entire script in VS Code with SQLite extension
-- ============================================================================

-- ============================================================================
-- PART 1: CREATE DATABASE AND TABLES
-- ============================================================================

-- Open or create database file
.open GoWildPark.db

-- Enable foreign key constraints
PRAGMA foreign_keys = ON;

-- ============================================================================
-- TABLE 1: tblKeeper
-- ============================================================================
CREATE TABLE IF NOT EXISTS tblKeeper (
    KeeperID TEXT(3) PRIMARY KEY,
    KeeperName TEXT(30) NOT NULL,
    DOB TEXT NOT NULL,
    Rank TEXT(10) NOT NULL,
    CHECK (Rank IN ('Senior', 'Standard', 'Junior'))
);

-- ============================================================================
-- TABLE 2: tblEnclosure
-- ============================================================================
CREATE TABLE IF NOT EXISTS tblEnclosure (
    EnclosureID TEXT(3) PRIMARY KEY,
    EnclosureType TEXT(20) NOT NULL,
    Location TEXT(20) NOT NULL,
    CHECK (EnclosureType IN ('Glass', 'Moat', 'Fence', 'Walled', 'Pen')),
    CHECK (Location IN ('North', 'South', 'East', 'West'))
);

-- ============================================================================
-- TABLE 3: tblSpecies
-- ============================================================================
CREATE TABLE IF NOT EXISTS tblSpecies (
    SpeciesID TEXT(5) PRIMARY KEY,
    SpeciesType TEXT(30) NOT NULL,
    SpeciesGroup TEXT(20) NOT NULL,
    Lifestyle TEXT(15) NOT NULL,
    ConservationStatus TEXT(25) NOT NULL,
    CHECK (SpeciesGroup IN ('Mammal', 'Reptile', 'Bird')),
    CHECK (Lifestyle IN ('Troop', 'Solitary', 'Herd', 'Pride', 'Social', 'Group')),
    CHECK (ConservationStatus IN ('Threatened', 'Critically Endangered', 'Vulnerable', 'Endangered', 'Least Concern'))
);

-- ============================================================================
-- TABLE 4: tblDiet
-- ============================================================================
CREATE TABLE IF NOT EXISTS tblDiet (
    DietID TEXT(3) PRIMARY KEY,
    DietType TEXT(15) NOT NULL,
    FeedsPerDay INTEGER NOT NULL,
    CHECK (DietType IN ('Omnivore', 'Herbivore', 'Carnivore')),
    CHECK (FeedsPerDay BETWEEN 1 AND 6)
);

-- ============================================================================
-- TABLE 5: tblAnimal
-- ============================================================================
CREATE TABLE IF NOT EXISTS tblAnimal (
    AnimalID TEXT(4) PRIMARY KEY,
    Name TEXT(30) NOT NULL,
    Gender TEXT(1) NOT NULL,
    YearArrived INTEGER NOT NULL,
    SpeciesID TEXT(5) NOT NULL,
    DietID TEXT(3) NOT NULL,
    KeeperID TEXT(3) NOT NULL,
    EnclosureID TEXT(3) NOT NULL,
    CHECK (Gender IN ('M', 'F')),
    CHECK (YearArrived BETWEEN 2000 AND 2025),
    FOREIGN KEY (SpeciesID) REFERENCES tblSpecies(SpeciesID) ON UPDATE CASCADE,
    FOREIGN KEY (DietID) REFERENCES tblDiet(DietID) ON UPDATE CASCADE,
    FOREIGN KEY (KeeperID) REFERENCES tblKeeper(KeeperID) ON UPDATE CASCADE,
    FOREIGN KEY (EnclosureID) REFERENCES tblEnclosure(EnclosureID) ON UPDATE CASCADE
);

-- ============================================================================
-- PART 2: INSERT DATA
-- ============================================================================

-- Insert Keepers
INSERT OR IGNORE INTO tblKeeper (KeeperID, KeeperName, DOB, Rank) VALUES
('K1', 'Dave', '1964-06-18', 'Senior'),
('K2', 'Kayden', '1985-01-21', 'Junior'),
('K3', 'Suki', '1998-08-09', 'Standard'),
('K4', 'Temi', '2000-04-16', 'Senior');

-- Insert Enclosures
INSERT OR IGNORE INTO tblEnclosure (EnclosureID, EnclosureType, Location) VALUES
('E1', 'Moat', 'North'),
('E2', 'Glass', 'South'),
('E3', 'Fence', 'East'),
('E4', 'Walled', 'West'),
('E5', 'Pen', 'North');

-- Insert Diets
INSERT OR IGNORE INTO tblDiet (DietID, DietType, FeedsPerDay) VALUES
('D1', 'Omnivore', 6),
('D2', 'Herbivore', 6),
('D3', 'Carnivore', 4);

-- Insert Species
INSERT OR IGNORE INTO tblSpecies (SpeciesID, SpeciesType, SpeciesGroup, Lifestyle, ConservationStatus) VALUES
('S3', 'Gorilla', 'Mammal', 'Troop', 'Threatened'),
('S4', 'Orang-utan', 'Mammal', 'Solitary', 'Critically Endangered'),
('S6', 'Rhinoceros', 'Mammal', 'Solitary', 'Critically Endangered'),
('S7', 'Crocodile', 'Reptile', 'Social', 'Vulnerable'),
('S8', 'Elephant', 'Mammal', 'Herd', 'Threatened'),
('S9', 'Armadillo', 'Mammal', 'Solitary', 'Endangered'),
('S10', 'Giant Tortoise', 'Reptile', 'Herd', 'Vulnerable'),
('S11', 'Lion', 'Mammal', 'Pride', 'Vulnerable'),
('S12', 'Raccoon', 'Mammal', 'Solitary', 'Least Concern'),
('S13', 'Leopard', 'Mammal', 'Solitary', 'Threatened'),
('S14', 'Chinchilla', 'Mammal', 'Solitary', 'Endangered'),
('S15', 'Tamarin', 'Mammal', 'Troop', 'Critically Endangered'),
('S16', 'Penguin', 'Bird', 'Group', 'Threatened'),
('S17', 'Sea Turtle', 'Reptile', 'Solitary', 'Endangered'),
('S18', 'Sloth', 'Mammal', 'Solitary', 'Endangered'),
('S19', 'Kakapo', 'Bird', 'Solitary', 'Endangered'),
('S20', 'Hippopotamus', 'Mammal', 'Herd', 'Vulnerable');

-- Insert Animals (Complete list from CSV)
INSERT OR IGNORE INTO tblAnimal (AnimalID, Name, Gender, YearArrived, SpeciesID, DietID, KeeperID, EnclosureID) VALUES
('A04', 'Oliver', 'M', 2011, 'S3', 'D1', 'K1', 'E2'),
('A06', 'Roger', 'M', 2000, 'S4', 'D1', 'K2', 'E3'),
('A07', 'Clive', 'M', 2013, 'S6', 'D2', 'K1', 'E1'),
('A08', 'Eddie', 'M', 2016, 'S7', 'D3', 'K2', 'E3'),
('A09', 'Arnie', 'M', 2012, 'S8', 'D2', 'K3', 'E4'),
('A10', 'Gavin', 'M', 2015, 'S9', 'D1', 'K3', 'E5'),
('A11', 'Lucy', 'F', 2011, 'S10', 'D2', 'K4', 'E2'),
('A12', 'Robbie', 'M', 2017, 'S11', 'D3', 'K4', 'E3'),
('A13', 'Laura', 'F', 2018, 'S12', 'D1', 'K2', 'E4'),
('A14', 'Casey', 'F', 2013, 'S13', 'D3', 'K1', 'E5'),
('A15', 'Trevor', 'M', 2000, 'S14', 'D2', 'K2', 'E5'),
('A16', 'Polly', 'F', 2017, 'S15', 'D1', 'K3', 'E2'),
('A17', 'Sarah', 'F', 2015, 'S16', 'D1', 'K4', 'E3'),
('A18', 'Stan', 'M', 2018, 'S17', 'D1', 'K4', 'E4'),
('A19', 'Kara', 'F', 2001, 'S18', 'D1', 'K1', 'E5'),
('A20', 'Henry', 'M', 2003, 'S19', 'D2', 'K2', 'E1'),
('A22', 'Eliza', 'F', 2003, 'S8', 'D2', 'K3', 'E2'),
('A23', 'George', 'M', 2000, 'S3', 'D1', 'K1', 'E3'),
('A24', 'Carlos', 'M', 2017, 'S7', 'D3', 'K2', 'E4'),
('A25', 'Lenie', 'F', 2015, 'S11', 'D3', 'K4', 'E5'),
('A26', 'Roberta', 'F', 2018, 'S12', 'D1', 'K2', 'E1'),
('A27', 'Peter', 'M', 2001, 'S16', 'D1', 'K3', 'E2'),
('A28', 'Percy', 'M', 2003, 'S16', 'D1', 'K4', 'E3'),
('A29', 'Petal', 'F', 2003, 'S16', 'D1', 'K1', 'E4'),
('A30', 'Sammie', 'F', 2013, 'S18', 'D1', 'K4', 'E5'),
('A31', 'Lionel', 'M', 2016, 'S11', 'D3', 'K2', 'E1'),
('A32', 'Gertrude', 'F', 2012, 'S3', 'D1', 'K1', 'E2'),
('A33', 'Olive', 'F', 2015, 'S4', 'D1', 'K3', 'E3'),
('A34', 'Ossie', 'M', 2011, 'S4', 'D1', 'K4', 'E4'),
('A35', 'Lena', 'F', 2017, 'S13', 'D3', 'K1', 'E5'),
('A36', 'Rommy', 'F', 2018, 'S6', 'D2', 'K2', 'E1'),
('A37', 'Tulisa', 'F', 2013, 'S15', 'D1', 'K3', 'E2'),
('A38', 'Chrissie', 'F', 2000, 'S7', 'D3', 'K1', 'E3'),
('A39', 'Elsie', 'F', 2017, 'S8', 'D2', 'K4', 'E4'),
('A40', 'Colin', 'M', 2015, 'S7', 'D3', 'K1', 'E5'),
('A41', 'Hattie', 'F', 2018, 'S20', 'D2', 'K4', 'E1'),
('A42', 'Robbie', 'M', 2017, 'S6', 'D2', 'K1', 'E2'),
('A43', 'Luna', 'F', 2018, 'S11', 'D3', 'K4', 'E3'),
('A44', 'Rebbi', 'M', 2013, 'S12', 'D1', 'K2', 'E4'),
('A45', 'Penni', 'F', 2000, 'S16', 'D1', 'K3', 'E5'),
('A46', 'Emmie', 'F', 2000, 'S8', 'D2', 'K1', 'E1'),
('A47', 'Lope', 'M', 2017, 'S13', 'D3', 'K1', 'E2'),
('A48', 'Cressida', 'F', 2015, 'S14', 'D2', 'K4', 'E3'),
('A49', 'Tommy', 'M', 2018, 'S15', 'D1', 'K2', 'E4');

-- ============================================================================
-- PART 3: QUERIES (Save these for your assignment)
-- ============================================================================

-- QUERY 1: Alphabetical list of keepers
.print '=== QUERY 1: Alphabetical List of Keepers ==='
SELECT KeeperID, KeeperName, Rank
FROM tblKeeper
ORDER BY KeeperName;

-- QUERY 2: Number of animals in each enclosure type
.print '=== QUERY 2: Number of Animals per Enclosure Type ==='
SELECT e.EnclosureType, COUNT(a.AnimalID) AS NumberOfAnimals
FROM tblEnclosure e
LEFT JOIN tblAnimal a ON e.EnclosureID = a.EnclosureID
GROUP BY e.EnclosureType;

-- QUERY 3: Parameter query for keeper rank (using Senior as example)
.print '=== QUERY 3: Keepers with Rank = Senior ==='
SELECT KeeperName, DOB
FROM tblKeeper
WHERE Rank = 'Senior';

-- QUERY 4: Species with total feeds more than 3 per day
.print '=== QUERY 4: Species with Total Feeds > 3 ==='
SELECT s.SpeciesType, SUM(d.FeedsPerDay) AS TotalFeeds
FROM tblAnimal a
INNER JOIN tblSpecies s ON a.SpeciesID = s.SpeciesID
INNER JOIN tblDiet d ON a.DietID = d.DietID
GROUP BY s.SpeciesType
HAVING SUM(d.FeedsPerDay) > 3;

-- QUERY 5: Omnivores that are critically endangered
.print '=== QUERY 5: Omnivores Critically Endangered ==='
SELECT a.AnimalID, a.YearArrived, a.SpeciesID, a.KeeperID
FROM tblAnimal a
INNER JOIN tblSpecies s ON a.SpeciesID = s.SpeciesID
INNER JOIN tblDiet d ON a.DietID = d.DietID
WHERE d.DietType = 'Omnivore' 
  AND s.ConservationStatus = 'Critically Endangered';

-- ============================================================================
-- PART 4: REPORT FOR DAVE AND TEMI
-- ============================================================================
.print '=== REPORT: Animals supervised by Dave and Temi ==='
SELECT k.KeeperName, a.AnimalID, a.Name, s.SpeciesType
FROM tblAnimal a
INNER JOIN tblKeeper k ON a.KeeperID = k.KeeperID
INNER JOIN tblSpecies s ON a.SpeciesID = s.SpeciesID
WHERE k.KeeperName IN ('Dave', 'Temi')
ORDER BY k.KeeperName, a.Name;

-- Count per keeper
.print '=== COUNT PER KEEPER ==='
SELECT k.KeeperName, COUNT(a.AnimalID) AS NumberOfAnimals
FROM tblAnimal a
INNER JOIN tblKeeper k ON a.KeeperID = k.KeeperID
WHERE k.KeeperName IN ('Dave', 'Temi')
GROUP BY k.KeeperName;

-- Overall total
.print '=== OVERALL TOTAL ==='
SELECT COUNT(*) AS TotalAnimals
FROM tblAnimal a
INNER JOIN tblKeeper k ON a.KeeperID = k.KeeperID
WHERE k.KeeperName IN ('Dave', 'Temi');

-- ============================================================================
-- PART 5: VALIDATION TESTS
-- ============================================================================
.print '=== VALIDATION TESTS ==='

-- Test 1: Check Gender values (should only be M or F)
SELECT 'Test 1: Invalid Gender values' AS Test,
       COUNT(*) AS Count
FROM tblAnimal
WHERE Gender NOT IN ('M', 'F');

-- Test 2: Check YearArrived range (should be between 2000 and 2025)
SELECT 'Test 2: YearArrived out of range' AS Test,
       COUNT(*) AS Count
FROM tblAnimal
WHERE YearArrived < 2000 OR YearArrived > 2025;

-- Test 3: Check Rank values (should be Senior, Standard, Junior)
SELECT 'Test 3: Invalid Rank values' AS Test,
       COUNT(*) AS Count
FROM tblKeeper
WHERE Rank NOT IN ('Senior', 'Standard', 'Junior');

-- Test 4: Check FeedsPerDay range (should be between 1 and 6)
SELECT 'Test 4: FeedsPerDay out of range' AS Test,
       COUNT(*) AS Count
FROM tblDiet
WHERE FeedsPerDay < 1 OR FeedsPerDay > 6;

-- Test 5: Check foreign key integrity (animals with invalid species)
SELECT 'Test 5: Animals with invalid SpeciesID' AS Test,
       COUNT(*) AS Count
FROM tblAnimal a
LEFT JOIN tblSpecies s ON a.SpeciesID = s.SpeciesID
WHERE s.SpeciesID IS NULL;

-- ============================================================================
-- DATABASE SUMMARY
-- ============================================================================
.print '=== DATABASE SUMMARY ==='
SELECT 'tblKeeper' AS TableName, COUNT(*) AS RowCount FROM tblKeeper
UNION ALL
SELECT 'tblEnclosure', COUNT(*) FROM tblEnclosure
UNION ALL
SELECT 'tblSpecies', COUNT(*) FROM tblSpecies
UNION ALL
SELECT 'tblDiet', COUNT(*) FROM tblDiet
UNION ALL
SELECT 'tblAnimal', COUNT(*) FROM tblAnimal;

.print '=== DATABASE CREATED SUCCESSFULLY ==='
.print 'Database file: GoWildPark.db'
.print 'Total tables: 5'
.print 'Total records: ' || (SELECT COUNT(*) FROM tblAnimal) || ' animals'