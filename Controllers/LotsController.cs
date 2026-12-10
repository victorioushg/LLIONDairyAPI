using LLIONDairyAPI.Models.Farm;
using LLIONDairyAPI.Repositories.Farm;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class LotsController : DairyApiController
{
    private readonly LotRepository _repo;

    public LotsController(LotRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("{organizationId}/{lotId}")]
    public IActionResult Get(int organizationId, int lotId)
    {
        return Results(() => _repo.Get(organizationId, lotId == 0 ? null : lotId));
    }

    [HttpPost]
    public IActionResult Save([FromBody] Lot lot)
    {
        return Results(() => _repo.Save(lot));
    }

    [HttpDelete("{lotId}")]
    public IActionResult Delete(int lotId)
    {
        return Results(() => _repo.Delete(lotId));
    }
}
