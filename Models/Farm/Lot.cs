using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Farm;

/// <summary>ProGan LOTE — agrupación lógica de animales.</summary>
public class Lot : AuditableEntity
{
    public int LotId { get; set; }
    public int OrganizationId { get; set; }
    public string Code { get; set; } = string.Empty;
    public string Name { get; set; } = string.Empty;
    public string? Purpose { get; set; }
    public string? Notes { get; set; }
}
