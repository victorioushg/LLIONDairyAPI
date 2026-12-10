using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Reproduction;

public enum ServiceType
{
    Natural = 1,
    ArtificialInsemination = 2,
    EmbryoTransfer = 3
}

/// <summary>ProGan SERVICIO.</summary>
public class BreedingService : AuditableEntity
{
    public int ServiceId { get; set; }
    public int OrganizationId { get; set; }
    public int FemaleAnimalId { get; set; }
    public int? MaleAnimalId { get; set; }
    public int? SemenId { get; set; }
    public DateTime ServiceDate { get; set; }
    public ServiceType ServiceType { get; set; } = ServiceType.ArtificialInsemination;
    public string? Technician { get; set; }
    public string? Notes { get; set; }

    public string? FemaleCode { get; set; }
    public string? MaleCode { get; set; }
}
