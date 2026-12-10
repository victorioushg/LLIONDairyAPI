using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Farm;

namespace LLIONDairyAPI.Repositories.Farm;

public class SectorRepository
{
    private readonly MySQLDataAccessor _accessor;

    public SectorRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<Sector> Get(int organizationId, int? sectorId = null)
    {
        return _accessor.Query<Sector>("dairy_sectors_get", new
        {
            _OrganizationId = organizationId,
            _SectorId = sectorId
        }, CommandType.StoredProcedure);
    }

    public int Save(Sector sector)
    {
        return _accessor.Insert("dairy_sector_save", new
        {
            _SectorId = sector.SectorId,
            _OrganizationId = sector.OrganizationId,
            _Code = sector.Code,
            _Name = sector.Name,
            _Notes = sector.Notes,
            _Deactivated = sector.Deactivated,
            _CreatedBy = sector.CreatedBy
        });
    }

    public int? Delete(int sectorId)
    {
        return _accessor.Update("dairy_sector_delete", new { _SectorId = sectorId });
    }
}
