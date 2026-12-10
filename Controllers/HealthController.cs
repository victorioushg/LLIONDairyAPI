using LLIONDairyAPI.Models.Health;
using LLIONDairyAPI.Repositories.Health;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class HealthController : DairyApiController
{
    private readonly HealthRepository _repo;

    public HealthController(HealthRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("vaccines/{organizationId}/{vaccineId}")]
    public IActionResult GetVaccines(int organizationId, int vaccineId)
    {
        return Results(() => _repo.GetVaccines(organizationId, vaccineId == 0 ? null : vaccineId));
    }

    [HttpPost("vaccines")]
    public IActionResult SaveVaccine([FromBody] Vaccine vaccine)
    {
        return Results(() => _repo.SaveVaccine(vaccine));
    }

    [HttpGet("vaccinations/{organizationId}/{vaccinationId}")]
    public IActionResult GetVaccinations(int organizationId, int vaccinationId, [FromQuery] int? animalId = null)
    {
        return Results(() => _repo.GetVaccinations(organizationId, vaccinationId == 0 ? null : vaccinationId, animalId));
    }

    [HttpPost("vaccinations")]
    public IActionResult SaveVaccination([FromBody] VaccinationRecord record)
    {
        return Results(() => _repo.SaveVaccination(record));
    }
}
