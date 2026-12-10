using System.Data;
using BaseLib.Data;
using LLIONDairyAPI.Models.Integration;
using LLIONDairyAPI.Options;
using Microsoft.Extensions.Options;

namespace LLIONDairyAPI.Repositories.Integration;

public class LlionPlusIntegrationRepository
{
    private readonly MySQLDataAccessor _accessor;
    private readonly LlionPlusOptions _options;

    public LlionPlusIntegrationRepository(
        MySQLDataAccessor accessor,
        IOptions<LlionPlusOptions> options)
    {
        _accessor = accessor;
        _options = options.Value;
    }

    public LlionPlusIntegrationStatus GetStatus()
    {
        var links = GetLinks().ToList();
        return new LlionPlusIntegrationStatus
        {
            Enabled = _options.Enabled,
            BaseUrl = _options.BaseUrl,
            LinkedOrganizations = links.Count(x => x.IsActive),
            Message = _options.Enabled
                ? "LlionPlus bridge enabled. Use /api/LlionPlus/links to manage organization mapping."
                : "LlionPlus bridge disabled. Dairy runs standalone (option C)."
        };
    }

    public IEnumerable<LlionPlusLink> GetLinks(int? dairyOrganizationId = null)
    {
        return _accessor.Query<LlionPlusLink>("dairy_llion_links_get", new
        {
            _DairyOrganizationId = dairyOrganizationId
        }, CommandType.StoredProcedure);
    }

    public int SaveLink(LlionPlusLink link)
    {
        return _accessor.Insert("dairy_llion_link_save", new
        {
            _LinkId = link.LinkId,
            _DairyOrganizationId = link.DairyOrganizationId,
            _LlionOrganizationId = link.LlionOrganizationId,
            _IsActive = link.IsActive,
            _Notes = link.Notes
        });
    }
}
