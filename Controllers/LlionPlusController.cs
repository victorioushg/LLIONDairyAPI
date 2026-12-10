using LLIONDairyAPI.Models.Integration;
using LLIONDairyAPI.Repositories.Integration;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

/// <summary>
/// Integration surface for future connection to llionPlus / llionAPI.
/// Dairy stays independent; this controller only manages the bridge.
/// </summary>
public class LlionPlusController : DairyApiController
{
    private readonly LlionPlusIntegrationRepository _repo;

    public LlionPlusController(LlionPlusIntegrationRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("status")]
    public IActionResult Status()
    {
        return Results(() => _repo.GetStatus());
    }

    [HttpGet("links")]
    public IActionResult GetLinks([FromQuery] int? dairyOrganizationId = null)
    {
        return Results(() => _repo.GetLinks(dairyOrganizationId));
    }

    [HttpPost("links")]
    public IActionResult SaveLink([FromBody] LlionPlusLink link)
    {
        return Results(() => _repo.SaveLink(link));
    }
}
