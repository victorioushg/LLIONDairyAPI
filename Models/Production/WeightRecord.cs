using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Production;

/// <summary>ProGan PESO.</summary>
public class WeightRecord : AuditableEntity
{
    public int WeightId { get; set; }
    public int OrganizationId { get; set; }
    public int AnimalId { get; set; }
    public DateTime WeightDate { get; set; }
    public decimal WeightKg { get; set; }
    public string? Notes { get; set; }

    public string? AnimalCode { get; set; }
}
