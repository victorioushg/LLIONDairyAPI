using LLIONDairyAPI.Models.Herd;
using LLIONDairyAPI.Repositories.Herd;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

public class BreedsController : DairyApiController
{
    private readonly BreedRepository _repo;

    public BreedsController(BreedRepository repo)
    {
        _repo = repo;
    }

    [HttpGet("{organizationId}/{breedId}")]
    public IActionResult Get(int organizationId, int breedId)
    {
        return Results(() => _repo.Get(organizationId, breedId == 0 ? null : breedId));
    }

    [HttpPost]
    public IActionResult Save([FromBody] Breed breed)
    {
        return Results(() => _repo.Save(breed));
    }

    [HttpDelete("{breedId}")]
    public IActionResult Delete(int breedId)
    {
        return Results(() => _repo.Delete(breedId));
    }
}
