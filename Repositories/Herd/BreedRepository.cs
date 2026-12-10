using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Herd;

namespace LLIONDairyAPI.Repositories.Herd;

public class BreedRepository
{
    private readonly MySQLDataAccessor _accessor;

    public BreedRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<Breed> Get(int organizationId, int? breedId = null)
    {
        return _accessor.Query<Breed>("dairy_breeds_get", new
        {
            _OrganizationId = organizationId,
            _BreedId = breedId
        }, CommandType.StoredProcedure);
    }

    public int Save(Breed breed)
    {
        return _accessor.Insert("dairy_breed_save", new
        {
            _BreedId = breed.BreedId,
            _OrganizationId = breed.OrganizationId,
            _Code = breed.Code,
            _Name = breed.Name,
            _Species = breed.Species,
            _Deactivated = breed.Deactivated,
            _CreatedBy = breed.CreatedBy
        });
    }

    public int? Delete(int breedId)
    {
        return _accessor.Update("dairy_breed_delete", new { _BreedId = breedId });
    }
}
