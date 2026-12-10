using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Herd;

public enum AnimalEntryType
{
    Purchase = 1,
    Birth = 2
}

public enum AnimalSex
{
    Female = 1,
    Male = 2
}

public enum ReproductiveStatus
{
    Unknown = 0,
    Open = 1,
    Pregnant = 2,
    Fresh = 3,
    Dry = 4,
    Culled = 5
}

/// <summary>ProGan Ficha Animal (CALIDANI / inventarios).</summary>
public class Animal : AuditableEntity
{
    public int AnimalId { get; set; }
    public int OrganizationId { get; set; }

    /// <summary>Código visible / arete.</summary>
    public string Code { get; set; } = string.Empty;
    public string? Name { get; set; }
    public string? ElectronicId { get; set; }

    public AnimalSex Sex { get; set; }
    public DateTime? BirthDate { get; set; }
    public AnimalEntryType EntryType { get; set; }
    public DateTime? EntryDate { get; set; }

    public int? BreedId { get; set; }
    public int? MotherId { get; set; }
    public int? FatherId { get; set; }
    public int? PastureId { get; set; }
    public int? LotId { get; set; }
    public int? GroupId { get; set; }

    public ReproductiveStatus ReproductiveStatus { get; set; } = ReproductiveStatus.Unknown;
    public string? Color { get; set; }
    public string? BrandMark { get; set; }
    public string? PhotoPath { get; set; }
    public string? Notes { get; set; }

    /// <summary>Optional link to llionPlus merchandise / fixed asset later.</summary>
    public int? LlionMerchandiseId { get; set; }

    public string? BreedName { get; set; }
    public string? PastureName { get; set; }
    public string? LotName { get; set; }
    public string? MotherCode { get; set; }
    public string? FatherCode { get; set; }
}
