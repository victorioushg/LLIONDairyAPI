namespace LLIONDairyAPI.Options;

/// <summary>
/// Future bridge settings so LLION Dairy can call / sync with llionPlus without
/// embedding ERP modules inside Dairy.
/// </summary>
public sealed class LlionPlusOptions
{
    public const string SectionName = "LlionPlus";

    public bool Enabled { get; set; }

    /// <summary>Base URL of llionAPI / llionPlus backend.</summary>
    public string BaseUrl { get; set; } = "http://localhost:5000";

    /// <summary>
    /// Shared tenant key. Dairy farms use OrganizationId aligned with llionPlus.
    /// </summary>
    public string SharedOrganizationKey { get; set; } = "OrganizationId";

    public bool SyncEmployees { get; set; }
    public bool SyncMerchandiseAsFeed { get; set; }
    public bool SyncCustomersAsBuyers { get; set; }
    public bool SyncVendorsAsSellers { get; set; }
}
