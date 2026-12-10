using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Production;

/// <summary>Producción lechera (Dairy) — extensión de PRDCCION ProGan.</summary>
public class MilkProduction : AuditableEntity
{
    public int MilkProductionId { get; set; }
    public int OrganizationId { get; set; }
    public int AnimalId { get; set; }
    public DateTime ProductionDate { get; set; }
    public decimal MorningLiters { get; set; }
    public decimal EveningLiters { get; set; }
    public decimal TotalLiters { get; set; }
    public decimal? FatPercent { get; set; }
    public decimal? ProteinPercent { get; set; }
    public int? LactationNumber { get; set; }
    public int? DaysInMilk { get; set; }
    public string? Notes { get; set; }

    public string? AnimalCode { get; set; }
}
