using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Health;

namespace LLIONDairyAPI.Repositories.Health;

public class HealthRepository
{
    private readonly MySQLDataAccessor _accessor;

    public HealthRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<Vaccine> GetVaccines(int organizationId, int? vaccineId = null)
    {
        return _accessor.Query<Vaccine>("dairy_vaccines_get", new
        {
            _OrganizationId = organizationId,
            _VaccineId = vaccineId
        }, CommandType.StoredProcedure);
    }

    public int SaveVaccine(Vaccine vaccine)
    {
        return _accessor.Insert("dairy_vaccine_save", new
        {
            _VaccineId = vaccine.VaccineId,
            _OrganizationId = vaccine.OrganizationId,
            _Code = vaccine.Code,
            _Name = vaccine.Name,
            _WithdrawalDays = vaccine.WithdrawalDays,
            _Notes = vaccine.Notes,
            _LlionMerchandiseId = vaccine.LlionMerchandiseId,
            _Deactivated = vaccine.Deactivated,
            _CreatedBy = vaccine.CreatedBy
        });
    }

    public IEnumerable<VaccinationRecord> GetVaccinations(int organizationId, int? vaccinationId = null, int? animalId = null)
    {
        return _accessor.Query<VaccinationRecord>("dairy_vaccinations_get", new
        {
            _OrganizationId = organizationId,
            _VaccinationId = vaccinationId,
            _AnimalId = animalId
        }, CommandType.StoredProcedure);
    }

    public int SaveVaccination(VaccinationRecord record)
    {
        return _accessor.Insert("dairy_vaccination_save", new
        {
            _VaccinationId = record.VaccinationId,
            _OrganizationId = record.OrganizationId,
            _AnimalId = record.AnimalId,
            _VaccineId = record.VaccineId,
            _VaccinationDate = record.VaccinationDate,
            _Dose = record.Dose,
            _LotNumber = record.LotNumber,
            _Technician = record.Technician,
            _Notes = record.Notes,
            _CreatedBy = record.CreatedBy
        });
    }
}
