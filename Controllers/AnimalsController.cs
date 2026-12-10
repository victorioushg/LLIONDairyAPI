using LLIONDairyAPI.Models.Herd;
using LLIONDairyAPI.Repositories.Herd;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class AnimalsController : DairyApiController
{
    private readonly AnimalRepository _repo;

    public AnimalsController(AnimalRepository repo)
    {
        _repo = repo;
    }

    /// <summary>Pass animalId = 0 for all animals in the organization.</summary>
    [HttpGet("{organizationId}/{animalId}")]
    public IActionResult Get(
        int organizationId,
        int animalId,
        [FromQuery] int? pastureId = null,
        [FromQuery] int? lotId = null)
    {
        return Results(() => _repo.Get(
            organizationId,
            animalId == 0 ? null : animalId,
            pastureId,
            lotId));
    }

    [HttpPost]
    public IActionResult Save([FromBody] Animal animal)
    {
        return Results(() =>
        {
            if (animal.PastureId is null or 0)
            {
                throw new InvalidOperationException(
                    "PastureId is required. Register sectors/pastures before animals (ProGan first step).");
            }

            if (animal.EntryType == AnimalEntryType.Birth &&
                (animal.MotherId is null or 0))
            {
                throw new InvalidOperationException(
                    "MotherId is required when EntryType is Birth.");
            }

            return _repo.Save(animal);
        });
    }

    [HttpDelete("{animalId}")]
    public IActionResult Delete(int animalId)
    {
        return Results(() => _repo.Delete(animalId));
    }
}
