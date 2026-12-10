using LLIONDairyAPI.Models.Farm;
using LLIONDairyAPI.Repositories.Farm;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class SectorsController : DairyApiController
{
    private readonly SectorRepository _repo;

    public SectorsController(SectorRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("{organizationId}/{sectorId}")]
    public IActionResult Get(int organizationId, int sectorId)
    {
        return Results(() => _repo.Get(organizationId, sectorId == 0 ? null : sectorId));
    }

    [HttpPost]
    public IActionResult Save([FromBody] Sector sector)
    {
        return Results(() => _repo.Save(sector));
    }

    [HttpDelete("{sectorId}")]
    public IActionResult Delete(int sectorId)
    {
        return Results(() => _repo.Delete(sectorId));
    }
}
