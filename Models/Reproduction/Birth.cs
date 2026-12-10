using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Reproduction;

/// <summary>ProGan PARTOS.</summary>
public class Birth : AuditableEntity
{
    public int BirthId { get; set; }
    public int OrganizationId { get; set; }
    public int MotherId { get; set; }
    public int? FatherId { get; set; }
    public int? CalfAnimalId { get; set; }
    public DateTime BirthDate { get; set; }
    public int CalvesCount { get; set; } = 1;
    public string? Ease { get; set; }
    public string? Notes { get; set; }

    public string? MotherCode { get; set; }
    public string? CalfCode { get; set; }
}
