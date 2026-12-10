using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Production;

namespace LLIONDairyAPI.Repositories.Production;

public class ProductionRepository
{
    private readonly MySQLDataAccessor _accessor;

    public ProductionRepository(MySQLDataAccessor accessor)
    {
        _accessor = accessor;
    }

    public IEnumerable<WeightRecord> GetWeights(int organizationId, int? weightId = null, int? animalId = null)
    {
        return _accessor.Query<WeightRecord>("dairy_weights_get", new
        {
            _OrganizationId = organizationId,
            _WeightId = weightId,
            _AnimalId = animalId
        }, CommandType.StoredProcedure);
    }

    public int SaveWeight(WeightRecord weight)
    {
        return _accessor.Insert("dairy_weight_save", new
        {
            _WeightId = weight.WeightId,
            _OrganizationId = weight.OrganizationId,
            _AnimalId = weight.AnimalId,
            _WeightDate = weight.WeightDate,
            _WeightKg = weight.WeightKg,
            _Notes = weight.Notes,
            _CreatedBy = weight.CreatedBy
        });
    }

    public IEnumerable<MilkProduction> GetMilk(int organizationId, int? milkProductionId = null, int? animalId = null, DateTime? from = null, DateTime? to = null)
    {
        return _accessor.Query<MilkProduction>("dairy_milk_get", new
        {
            _OrganizationId = organizationId,
            _MilkProductionId = milkProductionId,
            _AnimalId = animalId,
            _From = from,
            _To = to
        }, CommandType.StoredProcedure);
    }

    public int SaveMilk(MilkProduction milk)
    {
        if (milk.TotalLiters <= 0)
        {
            milk.TotalLiters = milk.MorningLiters + milk.EveningLiters;
        }

        return _accessor.Insert("dairy_milk_save", new
        {
            _MilkProductionId = milk.MilkProductionId,
            _OrganizationId = milk.OrganizationId,
            _AnimalId = milk.AnimalId,
            _ProductionDate = milk.ProductionDate,
            _MorningLiters = milk.MorningLiters,
            _EveningLiters = milk.EveningLiters,
            _TotalLiters = milk.TotalLiters,
            _FatPercent = milk.FatPercent,
            _ProteinPercent = milk.ProteinPercent,
            _LactationNumber = milk.LactationNumber,
            _DaysInMilk = milk.DaysInMilk,
            _Notes = milk.Notes,
            _CreatedBy = milk.CreatedBy
        });
    }
}
