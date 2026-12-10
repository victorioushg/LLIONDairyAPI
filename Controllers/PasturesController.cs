using LLIONDairyAPI.Models.Farm;
using LLIONDairyAPI.Repositories.Farm;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class PasturesController : DairyApiController
{
    private readonly PastureRepository _repo;

    public PasturesController(PastureRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("{organizationId}/{pastureId}")]
    public IActionResult Get(int organizationId, int pastureId, [FromQuery] int? sectorId = null)
    {
        return Results(() => _repo.Get(organizationId, pastureId == 0 ? null : pastureId, sectorId));
    }

    [HttpPost]
    public IActionResult Save([FromBody] Pasture pasture)
    {
        return Results(() => _repo.Save(pasture));
    }

    [HttpDelete("{pastureId}")]
    public IActionResult Delete(int pastureId)
    {
        return Results(() => _repo.Delete(pastureId));
    }
}
