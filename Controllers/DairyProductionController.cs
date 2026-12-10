using LLIONDairyAPI.Models.Production;
using LLIONDairyAPI.Repositories.Production;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class DairyProductionController : DairyApiController
{
    private readonly ProductionRepository _repo;

    public DairyProductionController(ProductionRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("weights/{organizationId}/{weightId}")]
    public IActionResult GetWeights(int organizationId, int weightId, [FromQuery] int? animalId = null)
    {
        return Results(() => _repo.GetWeights(organizationId, weightId == 0 ? null : weightId, animalId));
    }

    [HttpPost("weights")]
    public IActionResult SaveWeight([FromBody] WeightRecord weight)
    {
        return Results(() => _repo.SaveWeight(weight));
    }

    [HttpGet("milk/{organizationId}/{milkProductionId}")]
    public IActionResult GetMilk(
        int organizationId,
        int milkProductionId,
        [FromQuery] int? animalId = null,
        [FromQuery] DateTime? from = null,
        [FromQuery] DateTime? to = null)
    {
        return Results(() => _repo.GetMilk(
            organizationId,
            milkProductionId == 0 ? null : milkProductionId,
            animalId,
            from,
            to));
    }

    [HttpPost("milk")]
    public IActionResult SaveMilk([FromBody] MilkProduction milk)
    {
        return Results(() => _repo.SaveMilk(milk));
    }
}
