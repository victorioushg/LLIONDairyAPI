using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Movements;

namespace LLIONDairyAPI.Repositories.Movements;

public class MovementRepository
{
    private readonly MySQLDataAccessor _accessor;

    public MovementRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<Relocation> GetRelocations(int organizationId, int? relocationId = null, int? animalId = null)
    {
        return _accessor.Query<Relocation>("dairy_relocations_get", new
        {
            _OrganizationId = organizationId,
            _RelocationId = relocationId,
            _AnimalId = animalId
        }, CommandType.StoredProcedure);
    }

    public int SaveRelocation(Relocation relocation)
    {
        return _accessor.Insert("dairy_relocation_save", new
        {
            _RelocationId = relocation.RelocationId,
            _OrganizationId = relocation.OrganizationId,
            _AnimalId = relocation.AnimalId,
            _RelocationDate = relocation.RelocationDate,
            _FromPastureId = relocation.FromPastureId,
            _ToPastureId = relocation.ToPastureId,
            _FromLotId = relocation.FromLotId,
            _ToLotId = relocation.ToLotId,
            _Reason = relocation.Reason,
            _Notes = relocation.Notes,
            _CreatedBy = relocation.CreatedBy
        });
    }

    public IEnumerable<AnimalSale> GetSales(int organizationId, int? saleId = null)
    {
        return _accessor.Query<AnimalSale>("dairy_sales_get", new
        {
            _OrganizationId = organizationId,
            _SaleId = saleId
        }, CommandType.StoredProcedure);
    }

    public int SaveSale(AnimalSale sale)
    {
        return _accessor.Insert("dairy_sale_save", new
        {
            _SaleId = sale.SaleId,
            _OrganizationId = sale.OrganizationId,
            _AnimalId = sale.AnimalId,
            _SaleDate = sale.SaleDate,
            _BuyerName = sale.BuyerName,
            _WeightKg = sale.WeightKg,
            _Price = sale.Price,
            _Currency = sale.Currency,
            _Reason = sale.Reason,
            _Notes = sale.Notes,
            _LlionCustomerId = sale.LlionCustomerId,
            _LlionInvoiceId = sale.LlionInvoiceId,
            _CreatedBy = sale.CreatedBy
        });
    }

    public IEnumerable<AnimalDeath> GetDeaths(int organizationId, int? deathId = null)
    {
        return _accessor.Query<AnimalDeath>("dairy_deaths_get", new
        {
            _OrganizationId = organizationId,
            _DeathId = deathId
        }, CommandType.StoredProcedure);
    }

    public int SaveDeath(AnimalDeath death)
    {
        return _accessor.Insert("dairy_death_save", new
        {
            _DeathId = death.DeathId,
            _OrganizationId = death.OrganizationId,
            _AnimalId = death.AnimalId,
            _DeathDate = death.DeathDate,
            _Reason = death.Reason,
            _Notes = death.Notes,
            _CreatedBy = death.CreatedBy
        });
    }
}
