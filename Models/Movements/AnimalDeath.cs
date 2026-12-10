using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Movements;

/// <summary>ProGan MOTMTE — muerte / descarte.</summary>
public class AnimalDeath : AuditableEntity
{
    public int DeathId { get; set; }
    public int OrganizationId { get; set; }
    public int AnimalId { get; set; }
    public DateTime DeathDate { get; set; }
    public string? Reason { get; set; }
    public string? Notes { get; set; }

    public string? AnimalCode { get; set; }
}
