using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Health;

/// <summary>ProGan VACUNAS — catálogo.</summary>
public class Vaccine : AuditableEntity
{
    public int VaccineId { get; set; }
    public int OrganizationId { get; set; }
    public string Code { get; set; } = string.Empty;
    public string Name { get; set; } = string.Empty;
    public int? WithdrawalDays { get; set; }
    public string? Notes { get; set; }

    /// <summary>Optional link to llionPlus merchandise (medicines).</summary>
    public int? LlionMerchandiseId { get; set; }
}
