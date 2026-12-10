using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Farm;

namespace LLIONDairyAPI.Repositories.Farm;

public class PastureRepository
{
    private readonly MySQLDataAccessor _accessor;

    public PastureRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<Pasture> Get(int organizationId, int? pastureId = null, int? sectorId = null)
    {
        return _accessor.Query<Pasture>("dairy_pastures_get", new
        {
            _OrganizationId = organizationId,
            _PastureId = pastureId,
            _SectorId = sectorId
        }, CommandType.StoredProcedure);
    }

    public int Save(Pasture pasture)
    {
        return _accessor.Insert("dairy_pasture_save", new
        {
            _PastureId = pasture.PastureId,
            _OrganizationId = pasture.OrganizationId,
            _SectorId = pasture.SectorId,
            _Code = pasture.Code,
            _Name = pasture.Name,
            _AreaHa = pasture.AreaHa,
            _Capacity = pasture.Capacity,
            _IsFictitious = pasture.IsFictitious,
            _Notes = pasture.Notes,
            _Deactivated = pasture.Deactivated,
            _CreatedBy = pasture.CreatedBy
        });
    }

    public int? Delete(int pastureId)
    {
        return _accessor.Update("dairy_pasture_delete", new { _PastureId = pastureId });
    }
}
