-- LLION Dairy schema (MySQL)
-- Tenant key: OrganizationId (aligned with llionPlus for future bridge)

CREATE DATABASE IF NOT EXISTS llion_dairy CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE llion_dairy;

CREATE TABLE IF NOT EXISTS dairy_sector (
  SectorId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  Code VARCHAR(40) NOT NULL,
  Name VARCHAR(120) NOT NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY UX_dairy_sector_org_code (OrganizationId, Code)
);

CREATE TABLE IF NOT EXISTS dairy_pasture (
  PastureId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  SectorId INT NOT NULL,
  Code VARCHAR(40) NOT NULL,
  Name VARCHAR(120) NOT NULL,
  AreaHa DECIMAL(12,2) NULL,
  Capacity INT NULL,
  IsFictitious TINYINT(1) NOT NULL DEFAULT 0,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY UX_dairy_pasture_org_code (OrganizationId, Code),
  CONSTRAINT FK_dairy_pasture_sector FOREIGN KEY (SectorId) REFERENCES dairy_sector (SectorId)
);

CREATE TABLE IF NOT EXISTS dairy_lot (
  LotId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  Code VARCHAR(40) NOT NULL,
  Name VARCHAR(120) NOT NULL,
  Purpose VARCHAR(120) NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY UX_dairy_lot_org_code (OrganizationId, Code)
);

CREATE TABLE IF NOT EXISTS dairy_breed (
  BreedId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  Code VARCHAR(40) NOT NULL,
  Name VARCHAR(120) NOT NULL,
  Species VARCHAR(60) NULL DEFAULT 'Bovine',
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY UX_dairy_breed_org_code (OrganizationId, Code)
);

CREATE TABLE IF NOT EXISTS dairy_animal (
  AnimalId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  Code VARCHAR(60) NOT NULL,
  Name VARCHAR(120) NULL,
  ElectronicId VARCHAR(80) NULL,
  Sex TINYINT NOT NULL,
  BirthDate DATE NULL,
  EntryType TINYINT NOT NULL,
  EntryDate DATE NULL,
  BreedId INT NULL,
  MotherId INT NULL,
  FatherId INT NULL,
  PastureId INT NOT NULL,
  LotId INT NULL,
  GroupId INT NULL,
  ReproductiveStatus TINYINT NOT NULL DEFAULT 0,
  Color VARCHAR(60) NULL,
  BrandMark VARCHAR(80) NULL,
  PhotoPath VARCHAR(260) NULL,
  Notes VARCHAR(1000) NULL,
  LlionMerchandiseId INT NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY UX_dairy_animal_org_code (OrganizationId, Code),
  CONSTRAINT FK_dairy_animal_pasture FOREIGN KEY (PastureId) REFERENCES dairy_pasture (PastureId),
  CONSTRAINT FK_dairy_animal_breed FOREIGN KEY (BreedId) REFERENCES dairy_breed (BreedId),
  CONSTRAINT FK_dairy_animal_lot FOREIGN KEY (LotId) REFERENCES dairy_lot (LotId)
);

CREATE TABLE IF NOT EXISTS dairy_service (
  ServiceId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  FemaleAnimalId INT NOT NULL,
  MaleAnimalId INT NULL,
  SemenId INT NULL,
  ServiceDate DATE NOT NULL,
  ServiceType TINYINT NOT NULL,
  Technician VARCHAR(120) NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_service_female FOREIGN KEY (FemaleAnimalId) REFERENCES dairy_animal (AnimalId)
);

CREATE TABLE IF NOT EXISTS dairy_palpation (
  PalpationId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  AnimalId INT NOT NULL,
  ServiceId INT NULL,
  PalpationDate DATE NOT NULL,
  Result TINYINT NOT NULL,
  DaysPregnant INT NULL,
  ExpectedCalvingDate DATE NULL,
  Technician VARCHAR(120) NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_palpation_animal FOREIGN KEY (AnimalId) REFERENCES dairy_animal (AnimalId)
);

CREATE TABLE IF NOT EXISTS dairy_birth (
  BirthId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  MotherId INT NOT NULL,
  FatherId INT NULL,
  CalfAnimalId INT NULL,
  BirthDate DATE NOT NULL,
  CalvesCount INT NOT NULL DEFAULT 1,
  Ease VARCHAR(60) NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_birth_mother FOREIGN KEY (MotherId) REFERENCES dairy_animal (AnimalId)
);

CREATE TABLE IF NOT EXISTS dairy_vaccine (
  VaccineId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  Code VARCHAR(40) NOT NULL,
  Name VARCHAR(120) NOT NULL,
  WithdrawalDays INT NULL,
  Notes VARCHAR(500) NULL,
  LlionMerchandiseId INT NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  UNIQUE KEY UX_dairy_vaccine_org_code (OrganizationId, Code)
);

CREATE TABLE IF NOT EXISTS dairy_vaccination (
  VaccinationId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  AnimalId INT NOT NULL,
  VaccineId INT NOT NULL,
  VaccinationDate DATE NOT NULL,
  Dose VARCHAR(60) NULL,
  LotNumber VARCHAR(60) NULL,
  Technician VARCHAR(120) NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_vaccination_animal FOREIGN KEY (AnimalId) REFERENCES dairy_animal (AnimalId),
  CONSTRAINT FK_dairy_vaccination_vaccine FOREIGN KEY (VaccineId) REFERENCES dairy_vaccine (VaccineId)
);

CREATE TABLE IF NOT EXISTS dairy_weight (
  WeightId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  AnimalId INT NOT NULL,
  WeightDate DATE NOT NULL,
  WeightKg DECIMAL(10,2) NOT NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_weight_animal FOREIGN KEY (AnimalId) REFERENCES dairy_animal (AnimalId)
);

CREATE TABLE IF NOT EXISTS dairy_milk_production (
  MilkProductionId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  AnimalId INT NOT NULL,
  ProductionDate DATE NOT NULL,
  MorningLiters DECIMAL(10,2) NOT NULL DEFAULT 0,
  EveningLiters DECIMAL(10,2) NOT NULL DEFAULT 0,
  TotalLiters DECIMAL(10,2) NOT NULL DEFAULT 0,
  FatPercent DECIMAL(6,2) NULL,
  ProteinPercent DECIMAL(6,2) NULL,
  LactationNumber INT NULL,
  DaysInMilk INT NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_milk_animal FOREIGN KEY (AnimalId) REFERENCES dairy_animal (AnimalId)
);

CREATE TABLE IF NOT EXISTS dairy_relocation (
  RelocationId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  AnimalId INT NOT NULL,
  RelocationDate DATE NOT NULL,
  FromPastureId INT NULL,
  ToPastureId INT NOT NULL,
  FromLotId INT NULL,
  ToLotId INT NULL,
  Reason VARCHAR(200) NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_reloc_animal FOREIGN KEY (AnimalId) REFERENCES dairy_animal (AnimalId)
);

CREATE TABLE IF NOT EXISTS dairy_sale (
  SaleId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  AnimalId INT NOT NULL,
  SaleDate DATE NOT NULL,
  BuyerName VARCHAR(160) NULL,
  WeightKg DECIMAL(10,2) NULL,
  Price DECIMAL(14,2) NULL,
  Currency VARCHAR(10) NULL,
  Reason VARCHAR(200) NULL,
  Notes VARCHAR(500) NULL,
  LlionCustomerId INT NULL,
  LlionInvoiceId INT NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_sale_animal FOREIGN KEY (AnimalId) REFERENCES dairy_animal (AnimalId)
);

CREATE TABLE IF NOT EXISTS dairy_death (
  DeathId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  OrganizationId INT NOT NULL,
  AnimalId INT NOT NULL,
  DeathDate DATE NOT NULL,
  Reason VARCHAR(200) NULL,
  Notes VARCHAR(500) NULL,
  CreatedOn DATETIME NULL,
  CreatedBy VARCHAR(80) NULL,
  ModifiedOn DATETIME NULL,
  ModifiedBy VARCHAR(80) NULL,
  Deactivated TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT FK_dairy_death_animal FOREIGN KEY (AnimalId) REFERENCES dairy_animal (AnimalId)
);

CREATE TABLE IF NOT EXISTS dairy_llion_link (
  LinkId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  DairyOrganizationId INT NOT NULL,
  LlionOrganizationId INT NOT NULL,
  IsActive TINYINT(1) NOT NULL DEFAULT 1,
  LastSyncOn DATETIME NULL,
  LastSyncStatus VARCHAR(200) NULL,
  Notes VARCHAR(500) NULL,
  UNIQUE KEY UX_dairy_llion_org (DairyOrganizationId, LlionOrganizationId)
);
