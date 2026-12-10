using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Movements;

/// <summary>ProGan HISTREUB / REUGRU — reubicación.</summary>
public class Relocation : AuditableEntity
{
    public int RelocationId { get; set; }
    public int OrganizationId { get; set; }
    public int AnimalId { get; set; }
    public DateTime RelocationDate { get; set; }
    public int? FromPastureId { get; set; }
    public int ToPastureId { get; set; }
    public int? FromLotId { get; set; }
    public int? ToLotId { get; set; }
    public string? Reason { get; set; }
    public string? Notes { get; set; }

    public string? AnimalCode { get; set; }
}
