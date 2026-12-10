-- Event / production / movement procedures
USE llion_dairy;

DELIMITER $$

DROP PROCEDURE IF EXISTS dairy_services_get $$
CREATE PROCEDURE dairy_services_get(IN _OrganizationId INT, IN _ServiceId INT, IN _FemaleAnimalId INT)
BEGIN
  SELECT s.*, f.Code AS FemaleCode, m.Code AS MaleCode
  FROM dairy_service s
  LEFT JOIN dairy_animal f ON f.AnimalId = s.FemaleAnimalId
  LEFT JOIN dairy_animal m ON m.AnimalId = s.MaleAnimalId
  WHERE s.OrganizationId = _OrganizationId
    AND (_ServiceId IS NULL OR s.ServiceId = _ServiceId)
    AND (_FemaleAnimalId IS NULL OR s.FemaleAnimalId = _FemaleAnimalId)
    AND s.Deactivated = 0
  ORDER BY s.ServiceDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_service_save $$
CREATE PROCEDURE dairy_service_save(
  IN _ServiceId INT, IN _OrganizationId INT, IN _FemaleAnimalId INT, IN _MaleAnimalId INT,
  IN _SemenId INT, IN _ServiceDate DATE, IN _ServiceType TINYINT, IN _Technician VARCHAR(120),
  IN _Notes VARCHAR(500), IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _ServiceId IS NULL OR _ServiceId = 0 THEN
    INSERT INTO dairy_service (
      OrganizationId, FemaleAnimalId, MaleAnimalId, SemenId, ServiceDate, ServiceType, Technician, Notes, CreatedOn, CreatedBy
    ) VALUES (
      _OrganizationId, _FemaleAnimalId, _MaleAnimalId, _SemenId, _ServiceDate, _ServiceType, _Technician, _Notes, UTC_TIMESTAMP(), _CreatedBy
    );
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_service
    SET FemaleAnimalId = _FemaleAnimalId, MaleAnimalId = _MaleAnimalId, SemenId = _SemenId,
        ServiceDate = _ServiceDate, ServiceType = _ServiceType, Technician = _Technician, Notes = _Notes,
        ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE ServiceId = _ServiceId;
    SELECT _ServiceId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_palpations_get $$
CREATE PROCEDURE dairy_palpations_get(IN _OrganizationId INT, IN _PalpationId INT, IN _AnimalId INT)
BEGIN
  SELECT p.*, a.Code AS AnimalCode
  FROM dairy_palpation p
  LEFT JOIN dairy_animal a ON a.AnimalId = p.AnimalId
  WHERE p.OrganizationId = _OrganizationId
    AND (_PalpationId IS NULL OR p.PalpationId = _PalpationId)
    AND (_AnimalId IS NULL OR p.AnimalId = _AnimalId)
    AND p.Deactivated = 0
  ORDER BY p.PalpationDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_palpation_save $$
CREATE PROCEDURE dairy_palpation_save(
  IN _PalpationId INT, IN _OrganizationId INT, IN _AnimalId INT, IN _ServiceId INT,
  IN _PalpationDate DATE, IN _Result TINYINT, IN _DaysPregnant INT, IN _ExpectedCalvingDate DATE,
  IN _Technician VARCHAR(120), IN _Notes VARCHAR(500), IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _PalpationId IS NULL OR _PalpationId = 0 THEN
    INSERT INTO dairy_palpation (
      OrganizationId, AnimalId, ServiceId, PalpationDate, Result, DaysPregnant, ExpectedCalvingDate, Technician, Notes, CreatedOn, CreatedBy
    ) VALUES (
      _OrganizationId, _AnimalId, _ServiceId, _PalpationDate, _Result, _DaysPregnant, _ExpectedCalvingDate, _Technician, _Notes, UTC_TIMESTAMP(), _CreatedBy
    );
    SET @newId = LAST_INSERT_ID();
  ELSE
    UPDATE dairy_palpation
    SET AnimalId = _AnimalId, ServiceId = _ServiceId, PalpationDate = _PalpationDate, Result = _Result,
        DaysPregnant = _DaysPregnant, ExpectedCalvingDate = _ExpectedCalvingDate, Technician = _Technician,
        Notes = _Notes, ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE PalpationId = _PalpationId;
    SET @newId = _PalpationId;
  END IF;

  -- Auto-reclassify female like ProGan after palpation
  UPDATE dairy_animal
  SET ReproductiveStatus = CASE
        WHEN _Result = 2 THEN 2 -- Pregnant
        WHEN _Result = 1 THEN 1 -- Open
        ELSE ReproductiveStatus
      END,
      ModifiedOn = UTC_TIMESTAMP()
  WHERE AnimalId = _AnimalId;

  SELECT @newId;
END $$

DROP PROCEDURE IF EXISTS dairy_births_get $$
CREATE PROCEDURE dairy_births_get(IN _OrganizationId INT, IN _BirthId INT, IN _MotherId INT)
BEGIN
  SELECT b.*, m.Code AS MotherCode, c.Code AS CalfCode
  FROM dairy_birth b
  LEFT JOIN dairy_animal m ON m.AnimalId = b.MotherId
  LEFT JOIN dairy_animal c ON c.AnimalId = b.CalfAnimalId
  WHERE b.OrganizationId = _OrganizationId
    AND (_BirthId IS NULL OR b.BirthId = _BirthId)
    AND (_MotherId IS NULL OR b.MotherId = _MotherId)
    AND b.Deactivated = 0
  ORDER BY b.BirthDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_birth_save $$
CREATE PROCEDURE dairy_birth_save(
  IN _BirthId INT, IN _OrganizationId INT, IN _MotherId INT, IN _FatherId INT, IN _CalfAnimalId INT,
  IN _BirthDate DATE, IN _CalvesCount INT, IN _Ease VARCHAR(60), IN _Notes VARCHAR(500), IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _BirthId IS NULL OR _BirthId = 0 THEN
    INSERT INTO dairy_birth (
      OrganizationId, MotherId, FatherId, CalfAnimalId, BirthDate, CalvesCount, Ease, Notes, CreatedOn, CreatedBy
    ) VALUES (
      _OrganizationId, _MotherId, _FatherId, _CalfAnimalId, _BirthDate, IFNULL(_CalvesCount, 1), _Ease, _Notes, UTC_TIMESTAMP(), _CreatedBy
    );
    SET @newId = LAST_INSERT_ID();
  ELSE
    UPDATE dairy_birth
    SET MotherId = _MotherId, FatherId = _FatherId, CalfAnimalId = _CalfAnimalId, BirthDate = _BirthDate,
        CalvesCount = IFNULL(_CalvesCount, 1), Ease = _Ease, Notes = _Notes,
        ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE BirthId = _BirthId;
    SET @newId = _BirthId;
  END IF;

  UPDATE dairy_animal
  SET ReproductiveStatus = 3, ModifiedOn = UTC_TIMESTAMP()
  WHERE AnimalId = _MotherId;

  SELECT @newId;
END $$

DROP PROCEDURE IF EXISTS dairy_vaccines_get $$
CREATE PROCEDURE dairy_vaccines_get(IN _OrganizationId INT, IN _VaccineId INT)
BEGIN
  SELECT * FROM dairy_vaccine
  WHERE OrganizationId = _OrganizationId
    AND (_VaccineId IS NULL OR VaccineId = _VaccineId)
    AND Deactivated = 0
  ORDER BY Name;
END $$

DROP PROCEDURE IF EXISTS dairy_vaccine_save $$
CREATE PROCEDURE dairy_vaccine_save(
  IN _VaccineId INT, IN _OrganizationId INT, IN _Code VARCHAR(40), IN _Name VARCHAR(120),
  IN _WithdrawalDays INT, IN _Notes VARCHAR(500), IN _LlionMerchandiseId INT,
  IN _Deactivated TINYINT, IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _VaccineId IS NULL OR _VaccineId = 0 THEN
    INSERT INTO dairy_vaccine (OrganizationId, Code, Name, WithdrawalDays, Notes, LlionMerchandiseId, CreatedOn, CreatedBy, Deactivated)
    VALUES (_OrganizationId, _Code, _Name, _WithdrawalDays, _Notes, _LlionMerchandiseId, UTC_TIMESTAMP(), _CreatedBy, IFNULL(_Deactivated, 0));
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_vaccine
    SET Code = _Code, Name = _Name, WithdrawalDays = _WithdrawalDays, Notes = _Notes,
        LlionMerchandiseId = _LlionMerchandiseId, Deactivated = IFNULL(_Deactivated, 0),
        ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE VaccineId = _VaccineId;
    SELECT _VaccineId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_vaccinations_get $$
CREATE PROCEDURE dairy_vaccinations_get(IN _OrganizationId INT, IN _VaccinationId INT, IN _AnimalId INT)
BEGIN
  SELECT v.*, a.Code AS AnimalCode, vac.Name AS VaccineName
  FROM dairy_vaccination v
  LEFT JOIN dairy_animal a ON a.AnimalId = v.AnimalId
  LEFT JOIN dairy_vaccine vac ON vac.VaccineId = v.VaccineId
  WHERE v.OrganizationId = _OrganizationId
    AND (_VaccinationId IS NULL OR v.VaccinationId = _VaccinationId)
    AND (_AnimalId IS NULL OR v.AnimalId = _AnimalId)
    AND v.Deactivated = 0
  ORDER BY v.VaccinationDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_vaccination_save $$
CREATE PROCEDURE dairy_vaccination_save(
  IN _VaccinationId INT, IN _OrganizationId INT, IN _AnimalId INT, IN _VaccineId INT,
  IN _VaccinationDate DATE, IN _Dose VARCHAR(60), IN _LotNumber VARCHAR(60),
  IN _Technician VARCHAR(120), IN _Notes VARCHAR(500), IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _VaccinationId IS NULL OR _VaccinationId = 0 THEN
    INSERT INTO dairy_vaccination (
      OrganizationId, AnimalId, VaccineId, VaccinationDate, Dose, LotNumber, Technician, Notes, CreatedOn, CreatedBy
    ) VALUES (
      _OrganizationId, _AnimalId, _VaccineId, _VaccinationDate, _Dose, _LotNumber, _Technician, _Notes, UTC_TIMESTAMP(), _CreatedBy
    );
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_vaccination
    SET AnimalId = _AnimalId, VaccineId = _VaccineId, VaccinationDate = _VaccinationDate,
        Dose = _Dose, LotNumber = _LotNumber, Technician = _Technician, Notes = _Notes,
        ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE VaccinationId = _VaccinationId;
    SELECT _VaccinationId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_weights_get $$
CREATE PROCEDURE dairy_weights_get(IN _OrganizationId INT, IN _WeightId INT, IN _AnimalId INT)
BEGIN
  SELECT w.*, a.Code AS AnimalCode
  FROM dairy_weight w
  LEFT JOIN dairy_animal a ON a.AnimalId = w.AnimalId
  WHERE w.OrganizationId = _OrganizationId
    AND (_WeightId IS NULL OR w.WeightId = _WeightId)
    AND (_AnimalId IS NULL OR w.AnimalId = _AnimalId)
    AND w.Deactivated = 0
  ORDER BY w.WeightDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_weight_save $$
CREATE PROCEDURE dairy_weight_save(
  IN _WeightId INT, IN _OrganizationId INT, IN _AnimalId INT, IN _WeightDate DATE,
  IN _WeightKg DECIMAL(10,2), IN _Notes VARCHAR(500), IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _WeightId IS NULL OR _WeightId = 0 THEN
    INSERT INTO dairy_weight (OrganizationId, AnimalId, WeightDate, WeightKg, Notes, CreatedOn, CreatedBy)
    VALUES (_OrganizationId, _AnimalId, _WeightDate, _WeightKg, _Notes, UTC_TIMESTAMP(), _CreatedBy);
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_weight
    SET AnimalId = _AnimalId, WeightDate = _WeightDate, WeightKg = _WeightKg, Notes = _Notes,
        ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE WeightId = _WeightId;
    SELECT _WeightId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_milk_get $$
CREATE PROCEDURE dairy_milk_get(
  IN _OrganizationId INT, IN _MilkProductionId INT, IN _AnimalId INT, IN _From DATE, IN _To DATE
)
BEGIN
  SELECT m.*, a.Code AS AnimalCode
  FROM dairy_milk_production m
  LEFT JOIN dairy_animal a ON a.AnimalId = m.AnimalId
  WHERE m.OrganizationId = _OrganizationId
    AND (_MilkProductionId IS NULL OR m.MilkProductionId = _MilkProductionId)
    AND (_AnimalId IS NULL OR m.AnimalId = _AnimalId)
    AND (_From IS NULL OR m.ProductionDate >= _From)
    AND (_To IS NULL OR m.ProductionDate <= _To)
    AND m.Deactivated = 0
  ORDER BY m.ProductionDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_milk_save $$
CREATE PROCEDURE dairy_milk_save(
  IN _MilkProductionId INT, IN _OrganizationId INT, IN _AnimalId INT, IN _ProductionDate DATE,
  IN _MorningLiters DECIMAL(10,2), IN _EveningLiters DECIMAL(10,2), IN _TotalLiters DECIMAL(10,2),
  IN _FatPercent DECIMAL(6,2), IN _ProteinPercent DECIMAL(6,2), IN _LactationNumber INT,
  IN _DaysInMilk INT, IN _Notes VARCHAR(500), IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _MilkProductionId IS NULL OR _MilkProductionId = 0 THEN
    INSERT INTO dairy_milk_production (
      OrganizationId, AnimalId, ProductionDate, MorningLiters, EveningLiters, TotalLiters,
      FatPercent, ProteinPercent, LactationNumber, DaysInMilk, Notes, CreatedOn, CreatedBy
    ) VALUES (
      _OrganizationId, _AnimalId, _ProductionDate, _MorningLiters, _EveningLiters, _TotalLiters,
      _FatPercent, _ProteinPercent, _LactationNumber, _DaysInMilk, _Notes, UTC_TIMESTAMP(), _CreatedBy
    );
    SELECT LAST_INSERT_ID();
  ELSE
    UPDATE dairy_milk_production
    SET AnimalId = _AnimalId, ProductionDate = _ProductionDate, MorningLiters = _MorningLiters,
        EveningLiters = _EveningLiters, TotalLiters = _TotalLiters, FatPercent = _FatPercent,
        ProteinPercent = _ProteinPercent, LactationNumber = _LactationNumber, DaysInMilk = _DaysInMilk,
        Notes = _Notes, ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE MilkProductionId = _MilkProductionId;
    SELECT _MilkProductionId;
  END IF;
END $$

DROP PROCEDURE IF EXISTS dairy_relocations_get $$
CREATE PROCEDURE dairy_relocations_get(IN _OrganizationId INT, IN _RelocationId INT, IN _AnimalId INT)
BEGIN
  SELECT r.*, a.Code AS AnimalCode
  FROM dairy_relocation r
  LEFT JOIN dairy_animal a ON a.AnimalId = r.AnimalId
  WHERE r.OrganizationId = _OrganizationId
    AND (_RelocationId IS NULL OR r.RelocationId = _RelocationId)
    AND (_AnimalId IS NULL OR r.AnimalId = _AnimalId)
    AND r.Deactivated = 0
  ORDER BY r.RelocationDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_relocation_save $$
CREATE PROCEDURE dairy_relocation_save(
  IN _RelocationId INT, IN _OrganizationId INT, IN _AnimalId INT, IN _RelocationDate DATE,
  IN _FromPastureId INT, IN _ToPastureId INT, IN _FromLotId INT, IN _ToLotId INT,
  IN _Reason VARCHAR(200), IN _Notes VARCHAR(500), IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _RelocationId IS NULL OR _RelocationId = 0 THEN
    INSERT INTO dairy_relocation (
      OrganizationId, AnimalId, RelocationDate, FromPastureId, ToPastureId, FromLotId, ToLotId, Reason, Notes, CreatedOn, CreatedBy
    ) VALUES (
      _OrganizationId, _AnimalId, _RelocationDate, _FromPastureId, _ToPastureId, _FromLotId, _ToLotId, _Reason, _Notes, UTC_TIMESTAMP(), _CreatedBy
    );
    SET @newId = LAST_INSERT_ID();
  ELSE
    UPDATE dairy_relocation
    SET AnimalId = _AnimalId, RelocationDate = _RelocationDate, FromPastureId = _FromPastureId,
        ToPastureId = _ToPastureId, FromLotId = _FromLotId, ToLotId = _ToLotId,
        Reason = _Reason, Notes = _Notes, ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE RelocationId = _RelocationId;
    SET @newId = _RelocationId;
  END IF;

  UPDATE dairy_animal
  SET PastureId = _ToPastureId,
      LotId = COALESCE(_ToLotId, LotId),
      ModifiedOn = UTC_TIMESTAMP()
  WHERE AnimalId = _AnimalId;

  SELECT @newId;
END $$

DROP PROCEDURE IF EXISTS dairy_sales_get $$
CREATE PROCEDURE dairy_sales_get(IN _OrganizationId INT, IN _SaleId INT)
BEGIN
  SELECT s.*, a.Code AS AnimalCode
  FROM dairy_sale s
  LEFT JOIN dairy_animal a ON a.AnimalId = s.AnimalId
  WHERE s.OrganizationId = _OrganizationId
    AND (_SaleId IS NULL OR s.SaleId = _SaleId)
    AND s.Deactivated = 0
  ORDER BY s.SaleDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_sale_save $$
CREATE PROCEDURE dairy_sale_save(
  IN _SaleId INT, IN _OrganizationId INT, IN _AnimalId INT, IN _SaleDate DATE,
  IN _BuyerName VARCHAR(160), IN _WeightKg DECIMAL(10,2), IN _Price DECIMAL(14,2),
  IN _Currency VARCHAR(10), IN _Reason VARCHAR(200), IN _Notes VARCHAR(500),
  IN _LlionCustomerId INT, IN _LlionInvoiceId INT, IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _SaleId IS NULL OR _SaleId = 0 THEN
    INSERT INTO dairy_sale (
      OrganizationId, AnimalId, SaleDate, BuyerName, WeightKg, Price, Currency, Reason, Notes,
      LlionCustomerId, LlionInvoiceId, CreatedOn, CreatedBy
    ) VALUES (
      _OrganizationId, _AnimalId, _SaleDate, _BuyerName, _WeightKg, _Price, _Currency, _Reason, _Notes,
      _LlionCustomerId, _LlionInvoiceId, UTC_TIMESTAMP(), _CreatedBy
    );
    SET @newId = LAST_INSERT_ID();
  ELSE
    UPDATE dairy_sale
    SET AnimalId = _AnimalId, SaleDate = _SaleDate, BuyerName = _BuyerName, WeightKg = _WeightKg,
        Price = _Price, Currency = _Currency, Reason = _Reason, Notes = _Notes,
        LlionCustomerId = _LlionCustomerId, LlionInvoiceId = _LlionInvoiceId,
        ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE SaleId = _SaleId;
    SET @newId = _SaleId;
  END IF;

  UPDATE dairy_animal SET Deactivated = 1, ReproductiveStatus = 5, ModifiedOn = UTC_TIMESTAMP()
  WHERE AnimalId = _AnimalId;

  SELECT @newId;
END $$

DROP PROCEDURE IF EXISTS dairy_deaths_get $$
CREATE PROCEDURE dairy_deaths_get(IN _OrganizationId INT, IN _DeathId INT)
BEGIN
  SELECT d.*, a.Code AS AnimalCode
  FROM dairy_death d
  LEFT JOIN dairy_animal a ON a.AnimalId = d.AnimalId
  WHERE d.OrganizationId = _OrganizationId
    AND (_DeathId IS NULL OR d.DeathId = _DeathId)
    AND d.Deactivated = 0
  ORDER BY d.DeathDate DESC;
END $$

DROP PROCEDURE IF EXISTS dairy_death_save $$
CREATE PROCEDURE dairy_death_save(
  IN _DeathId INT, IN _OrganizationId INT, IN _AnimalId INT, IN _DeathDate DATE,
  IN _Reason VARCHAR(200), IN _Notes VARCHAR(500), IN _CreatedBy VARCHAR(80)
)
BEGIN
  IF _DeathId IS NULL OR _DeathId = 0 THEN
    INSERT INTO dairy_death (OrganizationId, AnimalId, DeathDate, Reason, Notes, CreatedOn, CreatedBy)
    VALUES (_OrganizationId, _AnimalId, _DeathDate, _Reason, _Notes, UTC_TIMESTAMP(), _CreatedBy);
    SET @newId = LAST_INSERT_ID();
  ELSE
    UPDATE dairy_death
    SET AnimalId = _AnimalId, DeathDate = _DeathDate, Reason = _Reason, Notes = _Notes,
        ModifiedOn = UTC_TIMESTAMP(), ModifiedBy = _CreatedBy
    WHERE DeathId = _DeathId;
    SET @newId = _DeathId;
  END IF;

  UPDATE dairy_animal SET Deactivated = 1, ReproductiveStatus = 5, ModifiedOn = UTC_TIMESTAMP()
  WHERE AnimalId = _AnimalId;

  SELECT @newId;
END $$

DELIMITER ;
