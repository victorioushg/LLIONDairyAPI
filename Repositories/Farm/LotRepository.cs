using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Farm;

namespace LLIONDairyAPI.Repositories.Farm;

public class LotRepository
{
    private readonly MySQLDataAccessor _accessor;

    public LotRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<Lot> Get(int organizationId, int? lotId = null)
    {
        return _accessor.Query<Lot>("dairy_lots_get", new
        {
            _OrganizationId = organizationId,
            _LotId = lotId
        }, CommandType.StoredProcedure);
    }

    public int Save(Lot lot)
    {
        return _accessor.Insert("dairy_lot_save", new
        {
            _LotId = lot.LotId,
            _OrganizationId = lot.OrganizationId,
            _Code = lot.Code,
            _Name = lot.Name,
            _Purpose = lot.Purpose,
            _Notes = lot.Notes,
            _Deactivated = lot.Deactivated,
            _CreatedBy = lot.CreatedBy
        });
    }

    public int? Delete(int lotId)
    {
        return _accessor.Update("dairy_lot_delete", new { _LotId = lotId });
    }
}
