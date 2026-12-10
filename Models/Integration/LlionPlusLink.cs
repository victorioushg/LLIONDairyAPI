namespace LLIONDairyAPI.Models.Integration;

/// <summary>
/// Maps a Dairy organization to a llionPlus organization for future sync.
/// </summary>
public class LlionPlusLink
{
    public int LinkId { get; set; }
    public int DairyOrganizationId { get; set; }
    public int LlionOrganizationId { get; set; }
    public bool IsActive { get; set; } = true;
    public DateTime? LastSyncOn { get; set; }
    public string? LastSyncStatus { get; set; }
    public string? Notes { get; set; }
}

public class LlionPlusIntegrationStatus
{
    public bool Enabled { get; set; }
    public string BaseUrl { get; set; } = string.Empty;
    public int LinkedOrganizations { get; set; }
    public string Message { get; set; } = string.Empty;
}
