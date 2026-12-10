using LLIONDairyAPI.Models.Common;

namespace LLIONDairyAPI.Models.Movements;

/// <summary>ProGan VTADESTI / MOTVTA — venta / destete comercial.</summary>
public class AnimalSale : AuditableEntity
{
    public int SaleId { get; set; }
    public int OrganizationId { get; set; }
    public int AnimalId { get; set; }
    public DateTime SaleDate { get; set; }
    public string? BuyerName { get; set; }
    public decimal? WeightKg { get; set; }
    public decimal? Price { get; set; }
    public string? Currency { get; set; }
    public string? Reason { get; set; }
    public string? Notes { get; set; }

    /// <summary>Future link to llionPlus customer / sales invoice.</summary>
    public int? LlionCustomerId { get; set; }
    public int? LlionInvoiceId { get; set; }

    public string? AnimalCode { get; set; }
}
