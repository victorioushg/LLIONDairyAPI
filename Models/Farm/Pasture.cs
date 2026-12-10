using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Farm;

/// <summary>ProGan POTRERO — ubicación física obligatoria del animal.</summary>
public class Pasture : AuditableEntity
{
    public int PastureId { get; set; }
    public int OrganizationId { get; set; }
    public int SectorId { get; set; }
    public string Code { get; set; } = string.Empty;
    public string Name { get; set; } = string.Empty;
    public decimal? AreaHa { get; set; }
    public int? Capacity { get; set; }
    public bool IsFictitious { get; set; }
    public string? Notes { get; set; }

    public string? SectorName { get; set; }
}
