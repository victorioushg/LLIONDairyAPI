using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Health;

/// <summary>ProGan REGVAC / INGVAC.</summary>
public class VaccinationRecord : AuditableEntity
{
    public int VaccinationId { get; set; }
    public int OrganizationId { get; set; }
    public int AnimalId { get; set; }
    public int VaccineId { get; set; }
    public DateTime VaccinationDate { get; set; }
    public string? Dose { get; set; }
    public string? LotNumber { get; set; }
    public string? Technician { get; set; }
    public string? Notes { get; set; }

    public string? AnimalCode { get; set; }
    public string? VaccineName { get; set; }
}
