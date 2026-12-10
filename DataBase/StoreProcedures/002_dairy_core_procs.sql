-- Core stored procedures for LLION Dairy (MySQL)
USE llion_dairy;

DELIMITER $$

DROP PROCEDURE IF EXISTS dairy_sectors_get $$
CREATE PROCEDURE dairy_sectors_get(
  IN _OrganizationId INT,
  IN _SectorId INT
)
BEGIN
  SELECT * FROM dairy_sector
  WHERE OrganizationId = _OrganizationId
    AND (_SectorId IS NULL OR SectorId = _SectorId)
    AND Deactivated = 0
  ORDER BY Name;
END $$

DROP PROCEDURE IF EXISTS dairy_sector_save $$
CREATE PROCEDURE dairy_sector_save(
  IN _SectorId INT,
  IN _OrganizationId INT,
  IN _Code VARCHAR(40),
  IN _Name VARCHAR(120),
  IN _Notes VARCHAR(500),
  IN _Deactivated TINYINT,
  IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _SectorId IS NULL OR _SectorId = 0 THEN
    INSERT INTO dairy_sector (OrganizationId, Code, Name, Notes, CreatedOn, CreatedBy, Deactivated)
    VALUES (_OrganizationId, _Code, _Name, _Notes, UTC_TIMESTAMP(), _CreatedBy, IFNULL(_Deactivated, 0));
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_sector
    SET Code = _Code,
        Name = _Name,
        Notes = _Notes,
        Deactivated = IFNULL(_Deactivated, 0),
        ModifiedOn = UTC_TIMESTAMP(),
        ModifiedBy = _CreatedBy
    WHERE SectorId = _SectorId;
    SELECT _SectorId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_sector_delete $$
CREATE PROCEDURE dairy_sector_delete(IN _SectorId INT)
BEGIN
  UPDATE dairy_sector SET Deactivated = 1, ModifiedOn = UTC_TIMESTAMP() WHERE SectorId = _SectorId;
  SELECT 1;
END $$

DROP PROCEDURE IF EXISTS dairy_pastures_get $$
CREATE PROCEDURE dairy_pastures_get(
  IN _OrganizationId INT,
  IN _PastureId INT,
  IN _SectorId INT
)
BEGIN
  SELECT p.*, s.Name AS SectorName
  FROM dairy_pasture p
  LEFT JOIN dairy_sector s ON s.SectorId = p.SectorId
  WHERE p.OrganizationId = _OrganizationId
    AND (_PastureId IS NULL OR p.PastureId = _PastureId)
    AND (_SectorId IS NULL OR p.SectorId = _SectorId)
    AND p.Deactivated = 0
  ORDER BY p.Name;
END $$

DROP PROCEDURE IF EXISTS dairy_pasture_save $$
CREATE PROCEDURE dairy_pasture_save(
  IN _PastureId INT,
  IN _OrganizationId INT,
  IN _SectorId INT,
  IN _Code VARCHAR(40),
  IN _Name VARCHAR(120),
  IN _AreaHa DECIMAL(12,2),
  IN _Capacity INT,
  IN _IsFictitious TINYINT,
  IN _Notes VARCHAR(500),
  IN _Deactivated TINYINT,
  IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _PastureId IS NULL OR _PastureId = 0 THEN
    INSERT INTO dairy_pasture (
      OrganizationId, SectorId, Code, Name, AreaHa, Capacity, IsFictitious, Notes, CreatedOn, CreatedBy, Deactivated
    ) VALUES (
      _OrganizationId, _SectorId, _Code, _Name, _AreaHa, _Capacity, IFNULL(_IsFictitious, 0), _Notes, UTC_TIMESTAMP(), _CreatedBy, IFNULL(_Deactivated, 0)
    );
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_pasture
    SET SectorId = _SectorId,
        Code = _Code,
        Name = _Name,
        AreaHa = _AreaHa,
        Capacity = _Capacity,
        IsFictitious = IFNULL(_IsFictitious, 0),
        Notes = _Notes,
        Deactivated = IFNULL(_Deactivated, 0),
        ModifiedOn = UTC_TIMESTAMP(),
        ModifiedBy = _CreatedBy
    WHERE PastureId = _PastureId;
    SELECT _PastureId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_pasture_delete $$
CREATE PROCEDURE dairy_pasture_delete(IN _PastureId INT)
BEGIN
  UPDATE dairy_pasture SET Deactivated = 1, ModifiedOn = UTC_TIMESTAMP() WHERE PastureId = _PastureId;
  SELECT 1;
END $$

DROP PROCEDURE IF EXISTS dairy_lots_get $$
CREATE PROCEDURE dairy_lots_get(IN _OrganizationId INT, IN _LotId INT)
BEGIN
  SELECT * FROM dairy_lot
  WHERE OrganizationId = _OrganizationId
    AND (_LotId IS NULL OR LotId = _LotId)
    AND Deactivated = 0
  ORDER BY Name;
END $$

DROP PROCEDURE IF EXISTS dairy_lot_save $$
CREATE PROCEDURE dairy_lot_save(
  IN _LotId INT,
  IN _OrganizationId INT,
  IN _Code VARCHAR(40),
  IN _Name VARCHAR(120),
  IN _Purpose VARCHAR(120),
  IN _Notes VARCHAR(500),
  IN _Deactivated TINYINT,
  IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _LotId IS NULL OR _LotId = 0 THEN
    INSERT INTO dairy_lot (OrganizationId, Code, Name, Purpose, Notes, CreatedOn, CreatedBy, Deactivated)
    VALUES (_OrganizationId, _Code, _Name, _Purpose, _Notes, UTC_TIMESTAMP(), _CreatedBy, IFNULL(_Deactivated, 0));
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_lot
    SET Code = _Code, Name = _Name, Purpose = _Purpose, Notes = _Notes,
        Deactivated = IFNULL(_Deactivated, 0), ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE LotId = _LotId;
    SELECT _LotId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_lot_delete $$
CREATE PROCEDURE dairy_lot_delete(IN _LotId INT)
BEGIN
  UPDATE dairy_lot SET Deactivated = 1, ModifiedOn = UTC_TIMESTAMP() WHERE LotId = _LotId;
  SELECT 1;
END $$

DROP PROCEDURE IF EXISTS dairy_breeds_get $$
CREATE PROCEDURE dairy_breeds_get(IN _OrganizationId INT, IN _BreedId INT)
BEGIN
  SELECT * FROM dairy_breed
  WHERE OrganizationId = _OrganizationId
    AND (_BreedId IS NULL OR BreedId = _BreedId)
    AND Deactivated = 0
  ORDER BY Name;
END $$

DROP PROCEDURE IF EXISTS dairy_breed_save $$
CREATE PROCEDURE dairy_breed_save(
  IN _BreedId INT,
  IN _OrganizationId INT,
  IN _Code VARCHAR(40),
  IN _Name VARCHAR(120),
  IN _Species VARCHAR(60),
  IN _Deactivated TINYINT,
  IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _BreedId IS NULL OR _BreedId = 0 THEN
    INSERT INTO dairy_breed (OrganizationId, Code, Name, Species, CreatedOn, CreatedBy, Deactivated)
    VALUES (_OrganizationId, _Code, _Name, IFNULL(_Species, 'Bovine'), UTC_TIMESTAMP(), _CreatedBy, IFNULL(_Deactivated, 0));
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_breed
    SET Code = _Code, Name = _Name, Species = IFNULL(_Species, 'Bovine'),
        Deactivated = IFNULL(_Deactivated, 0), ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE BreedId = _BreedId;
    SELECT _BreedId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_breed_delete $$
CREATE PROCEDURE dairy_breed_delete(IN _BreedId INT)
BEGIN
  UPDATE dairy_breed SET Deactivated = 1, ModifiedOn = UTC_TIMESTAMP() WHERE BreedId = _BreedId;
  SELECT 1;
END $$

DROP PROCEDURE IF EXISTS dairy_animals_get $$
CREATE PROCEDURE dairy_animals_get(
  IN _OrganizationId INT,
  IN _AnimalId INT,
  IN _PastureId INT,
  IN _LotId INT
)
BEGIN
  SELECT a.*,
         b.Name AS BreedName,
         p.Name AS PastureName,
         l.Name AS LotName,
         m.Code AS MotherCode,
         f.Code AS FatherCode
  FROM dairy_animal a
  LEFT JOIN dairy_breed b ON b.BreedId = a.BreedId
  LEFT JOIN dairy_pasture p ON p.PastureId = a.PastureId
  LEFT JOIN dairy_lot l ON l.LotId = a.LotId
  LEFT JOIN dairy_animal m ON m.AnimalId = a.MotherId
  LEFT JOIN dairy_animal f ON f.AnimalId = a.FatherId
  WHERE a.OrganizationId = _OrganizationId
    AND (_AnimalId IS NULL OR a.AnimalId = _AnimalId)
    AND (_PastureId IS NULL OR a.PastureId = _PastureId)
    AND (_LotId IS NULL OR a.LotId = _LotId)
    AND a.Deactivated = 0
  ORDER BY a.Code;
END $$

DROP PROCEDURE IF EXISTS dairy_animal_save $$
CREATE PROCEDURE dairy_animal_save(
  IN _AnimalId INT,
  IN _OrganizationId INT,
  IN _Code VARCHAR(60),
  IN _Name VARCHAR(120),
  IN _ElectronicId VARCHAR(80),
  IN _Sex TINYINT,
  IN _BirthDate DATE,
  IN _EntryType TINYINT,
  IN _EntryDate DATE,
  IN _BreedId INT,
  IN _MotherId INT,
  IN _FatherId INT,
  IN _PastureId INT,
  IN _LotId INT,
  IN _GroupId INT,
  IN _ReproductiveStatus TINYINT,
  IN _Color VARCHAR(60),
  IN _BrandMark VARCHAR(80),
  IN _PhotoPath VARCHAR(260),
  IN _Notes VARCHAR(1000),
  IN _LlionMerchandiseId INT,
  IN _Deactivated TINYINT,
  IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _AnimalId IS NULL OR _AnimalId = 0 THEN
    INSERT INTO dairy_animal (
      OrganizationId, Code, Name, ElectronicId, Sex, BirthDate, EntryType, EntryDate,
      BreedId, MotherId, FatherId, PastureId, LotId, GroupId, ReproductiveStatus,
      Color, BrandMark, PhotoPath, Notes, LlionMerchandiseId, CreatedOn, CreatedBy, Deactivated
    ) VALUES (
      _OrganizationId, _Code, _Name, _ElectronicId, _Sex, _BirthDate, _EntryType, _EntryDate,
      _BreedId, _MotherId, _FatherId, _PastureId, _LotId, _GroupId, IFNULL(_ReproductiveStatus, 0),
      _Color, _BrandMark, _PhotoPath, _Notes, _LlionMerchandiseId, UTC_TIMESTAMP(), _CreatedBy, IFNULL(_Deactivated, 0)
    );
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_animal
    SET Code = _Code, Name = _Name, ElectronicId = _ElectronicId, Sex = _Sex, BirthDate = _BirthDate,
        EntryType = _EntryType, EntryDate = _EntryDate, BreedId = _BreedId, MotherId = _MotherId,
        FatherId = _FatherId, PastureId = _PastureId, LotId = _LotId, GroupId = _GroupId,
        ReproductiveStatus = IFNULL(_ReproductiveStatus, 0), Color = _Color, BrandMark = _BrandMark,
        PhotoPath = _PhotoPath, Notes = _Notes, LlionMerchandiseId = _LlionMerchandiseId,
        Deactivated = IFNULL(_Deactivated, 0), ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE AnimalId = _AnimalId;
    SELECT _AnimalId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_animal_delete $$
CREATE PROCEDURE dairy_animal_delete(IN _AnimalId INT)
BEGIN
  UPDATE dairy_animal SET Deactivated = 1, ModifiedOn = UTC_TIMESTAMP() WHERE AnimalId = _AnimalId;
  SELECT 1;
END $$

DROP PROCEDURE IF EXISTS dairy_animal_set_repro_status $$
CREATE PROCEDURE dairy_animal_set_repro_status(IN _AnimalId INT, IN _ReproductiveStatus TINYINT)
BEGIN
  UPDATE dairy_animal
  SET ReproductiveStatus = _ReproductiveStatus, ModifiedOn = UTC_TIMESTAMP()
  WHERE AnimalId = _AnimalId;
  SELECT 1;
END $$

DROP PROCEDURE IF EXISTS dairy_llion_links_get $$
CREATE PROCEDURE dairy_llion_links_get(IN _DairyOrganizationId INT)
BEGIN
  SELECT * FROM dairy_llion_link
  WHERE (_DairyOrganizationId IS NULL OR DairyOrganizationId = _DairyOrganizationId);
END $$

DROP PROCEDURE IF EXISTS dairy_llion_link_save $$
CREATE PROCEDURE dairy_llion_link_save(
  IN _LinkId INT,
  IN _DairyOrganizationId INT,
  IN _LlionOrganizationId INT,
  IN _IsActive TINYINT,
  IN _Notes VARCHAR(500)
)
BEGIN
  IF _LinkId IS NULL OR _LinkId = 0 THEN
    INSERT INTO dairy_llion_link (DairyOrganizationId, LlionOrganizationId, IsActive, Notes)
    VALUES (_DairyOrganizationId, _LlionOrganizationId, IFNULL(_IsActive, 1), _Notes);
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_llion_link
    SET DairyOrganizationId = _DairyOrganizationId,
        LlionOrganizationId = _LlionOrganizationId,
        IsActive = IFNULL(_IsActive, 1),
        Notes = _Notes
    WHERE LinkId = _LinkId;
    SELECT _LinkId;
  END IF;
END $$

DELIMITER ;
