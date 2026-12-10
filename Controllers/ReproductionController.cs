using LLIONDairyAPI.Models.Reproduction;
using LLIONDairyAPI.Repositories.Reproduction;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class ReproductionController : DairyApiController
{
    private readonly ReproductionRepository _repo;

    public ReproductionController(ReproductionRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("services/{organizationId}/{serviceId}")]
    public IActionResult GetServices(int organizationId, int serviceId, [FromQuery] int? femaleAnimalId = null)
    {
        return Results(() => _repo.GetServices(organizationId, serviceId == 0 ? null : serviceId, femaleAnimalId));
    }

    [HttpPost("services")]
    public IActionResult SaveService([FromBody] BreedingService service)
    {
        return Results(() => _repo.SaveService(service));
    }

    [HttpGet("palpations/{organizationId}/{palpationId}")]
    public IActionResult GetPalpations(int organizationId, int palpationId, [FromQuery] int? animalId = null)
    {
        return Results(() => _repo.GetPalpations(organizationId, palpationId == 0 ? null : palpationId, animalId));
    }

    [HttpPost("palpations")]
    public IActionResult SavePalpation([FromBody] Palpation palpation)
    {
        return Results(() => _repo.SavePalpation(palpation));
    }

    [HttpGet("births/{organizationId}/{birthId}")]
    public IActionResult GetBirths(int organizationId, int birthId, [FromQuery] int? motherId = null)
    {
        return Results(() => _repo.GetBirths(organizationId, birthId == 0 ? null : birthId, motherId));
    }

    [HttpPost("births")]
    public IActionResult SaveBirth([FromBody] Birth birth)
    {
        return Results(() => _repo.SaveBirth(birth));
    }
}
