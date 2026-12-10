using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Farm;

/// <summary>ProGan SECTOR — sección de finca/rancho.</summary>
public class Sector : AuditableEntity
{
    public int SectorId { get; set; }
    public int OrganizationId { get; set; }
    public string Code { get; set; } = string.Empty;
    public string Name { get; set; } = string.Empty;
    public string? Notes { get; set; }
}
