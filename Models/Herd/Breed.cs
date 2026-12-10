using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Herd;

/// <summary>ProGan RAZAS.</summary>
public class Breed : AuditableEntity
{
    public int BreedId { get; set; }
    public int OrganizationId { get; set; }
    public string Code { get; set; } = string.Empty;
    public string Name { get; set; } = string.Empty;
    public string? Species { get; set; } = "Bovine";
}
