using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Herd;

namespace LLIONDairyAPI.Repositories.Herd;

public class AnimalRepository
{
    private readonly MySQLDataAccessor _accessor;

    public AnimalRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<Animal> Get(int organizationId, int? animalId = null, int? pastureId = null, int? lotId = null)
    {
        return _accessor.Query<Animal>("dairy_animals_get", new
        {
            _OrganizationId = organizationId,
            _AnimalId = animalId,
            _PastureId = pastureId,
            _LotId = lotId
        }, CommandType.StoredProcedure);
    }

    public int Save(Animal animal)
    {
        return _accessor.Insert("dairy_animal_save", new
        {
            _AnimalId = animal.AnimalId,
            _OrganizationId = animal.OrganizationId,
            _Code = animal.Code,
            _Name = animal.Name,
            _ElectronicId = animal.ElectronicId,
            _Sex = (int)animal.Sex,
            _BirthDate = animal.BirthDate,
            _EntryType = (int)animal.EntryType,
            _EntryDate = animal.EntryDate,
            _BreedId = animal.BreedId,
            _MotherId = animal.MotherId,
            _FatherId = animal.FatherId,
            _PastureId = animal.PastureId,
            _LotId = animal.LotId,
            _GroupId = animal.GroupId,
            _ReproductiveStatus = (int)animal.ReproductiveStatus,
            _Color = animal.Color,
            _BrandMark = animal.BrandMark,
            _PhotoPath = animal.PhotoPath,
            _Notes = animal.Notes,
            _LlionMerchandiseId = animal.LlionMerchandiseId,
            _Deactivated = animal.Deactivated,
            _CreatedBy = animal.CreatedBy
        });
    }

    public int? Delete(int animalId)
    {
        return _accessor.Update("dairy_animal_delete", new { _AnimalId = animalId });
    }

    public int? UpdateReproductiveStatus(int animalId, ReproductiveStatus status)
    {
        return _accessor.Update("dairy_animal_set_repro_status", new
        {
            _AnimalId = animalId,
            _ReproductiveStatus = (int)status
        });
    }
}
