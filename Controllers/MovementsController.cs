using LLIONDairyAPI.Models.Movements;
using LLIONDairyAPI.Repositories.Movements;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class MovementsController : DairyApiController
{
    private readonly MovementRepository _repo;

    public MovementsController(MovementRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("relocations/{organizationId}/{relocationId}")]
    public IActionResult GetRelocations(int organizationId, int relocationId, [FromQuery] int? animalId = null)
    {
        return Results(() => _repo.GetRelocations(organizationId, relocationId == 0 ? null : relocationId, animalId));
    }

    [HttpPost("relocations")]
    public IActionResult SaveRelocation([FromBody] Relocation relocation)
    {
        return Results(() => _repo.SaveRelocation(relocation));
    }

    [HttpGet("sales/{organizationId}/{saleId}")]
    public IActionResult GetSales(int organizationId, int saleId)
    {
        return Results(() => _repo.GetSales(organizationId, saleId == 0 ? null : saleId));
    }

    [HttpPost("sales")]
    public IActionResult SaveSale([FromBody] AnimalSale sale)
    {
        return Results(() => _repo.SaveSale(sale));
    }

    [HttpGet("deaths/{organizationId}/{deathId}")]
    public IActionResult GetDeaths(int organizationId, int deathId)
    {
        return Results(() => _repo.GetDeaths(organizationId, deathId == 0 ? null : deathId));
    }

    [HttpPost("deaths")]
    public IActionResult SaveDeath([FromBody] AnimalDeath death)
    {
        return Results(() => _repo.SaveDeath(death));
    }
}
