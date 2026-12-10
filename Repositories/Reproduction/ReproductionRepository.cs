using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Reproduction;

namespace LLIONDairyAPI.Repositories.Reproduction;

public class ReproductionRepository
{
    private readonly MySQLDataAccessor _accessor;

    public ReproductionRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<BreedingService> GetServices(int organizationId, int? serviceId = null, int? femaleAnimalId = null)
    {
        return _accessor.Query<BreedingService>("dairy_services_get", new
        {
            _OrganizationId = organizationId,
            _ServiceId = serviceId,
            _FemaleAnimalId = femaleAnimalId
        }, CommandType.StoredProcedure);
    }

    public int SaveService(BreedingService service)
    {
        return _accessor.Insert("dairy_service_save", new
        {
            _ServiceId = service.ServiceId,
            _OrganizationId = service.OrganizationId,
            _FemaleAnimalId = service.FemaleAnimalId,
            _MaleAnimalId = service.MaleAnimalId,
            _SemenId = service.SemenId,
            _ServiceDate = service.ServiceDate,
            _ServiceType = (int)service.ServiceType,
            _Technician = service.Technician,
            _Notes = service.Notes,
            _CreatedBy = service.CreatedBy
        });
    }

    public IEnumerable<Palpation> GetPalpations(int organizationId, int? palpationId = null, int? animalId = null)
    {
        return _accessor.Query<Palpation>("dairy_palpations_get", new
        {
            _OrganizationId = organizationId,
            _PalpationId = palpationId,
            _AnimalId = animalId
        }, CommandType.StoredProcedure);
    }

    public int SavePalpation(Palpation palpation)
    {
        return _accessor.Insert("dairy_palpation_save", new
        {
            _PalpationId = palpation.PalpationId,
            _OrganizationId = palpation.OrganizationId,
            _AnimalId = palpation.AnimalId,
            _ServiceId = palpation.ServiceId,
            _PalpationDate = palpation.PalpationDate,
            _Result = (int)palpation.Result,
            _DaysPregnant = palpation.DaysPregnant,
            _ExpectedCalvingDate = palpation.ExpectedCalvingDate,
            _Technician = palpation.Technician,
            _Notes = palpation.Notes,
            _CreatedBy = palpation.CreatedBy
        });
    }

    public IEnumerable<Birth> GetBirths(int organizationId, int? birthId = null, int? motherId = null)
    {
        return _accessor.Query<Birth>("dairy_births_get", new
        {
            _OrganizationId = organizationId,
            _BirthId = birthId,
            _MotherId = motherId
        }, CommandType.StoredProcedure);
    }

    public int SaveBirth(Birth birth)
    {
        return _accessor.Insert("dairy_birth_save", new
        {
            _BirthId = birth.BirthId,
            _OrganizationId = birth.OrganizationId,
            _MotherId = birth.MotherId,
            _FatherId = birth.FatherId,
            _CalfAnimalId = birth.CalfAnimalId,
            _BirthDate = birth.BirthDate,
            _CalvesCount = birth.CalvesCount,
            _Ease = birth.Ease,
            _Notes = birth.Notes,
            _CreatedBy = birth.CreatedBy
        });
    }
}
