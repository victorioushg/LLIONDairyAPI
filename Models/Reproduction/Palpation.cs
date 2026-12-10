using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Reproduction;

public enum PregnancyResult
{
    Unknown = 0,
    Open = 1,
    Pregnant = 2,
    Doubtful = 3,
    Resorption = 4
}

/// <summary>ProGan PALPCNES — diagnóstico de preñez (reclasifica vacas).</summary>
public class Palpation : AuditableEntity
{
    public int PalpationId { get; set; }
    public int OrganizationId { get; set; }
    public int AnimalId { get; set; }
    public int? ServiceId { get; set; }
    public DateTime PalpationDate { get; set; }
    public PregnancyResult Result { get; set; }
    public int? DaysPregnant { get; set; }
    public DateTime? ExpectedCalvingDate { get; set; }
    public string? Technician { get; set; }
    public string? Notes { get; set; }

    public string? AnimalCode { get; set; }
}
