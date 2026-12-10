using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LLIONDairyAPI.Controllers;

[ApiController]
[Route("api/[controller]")]
[AllowAnonymous]
public class HealthCheckController : ControllerBase
{
    [HttpGet]
    public IActionResult Get()
    {
        return Ok(new
        {
            service = "LLIONDairyAPI",
            status = "ok",
            product = "LLION Dairy",
            description = "Livestock, Lactation, Inventory, Operations & Nutrition",
            utc = DateTime.UtcNow
        });
    }
}
