using BaseLib.Api;
using Microsoft.AspNetCore.Authorization;

namespace LLIONDairyAPI.Controllers;

/// <summary>
/// Base controller for Dairy endpoints. Mirrors llionAPI LlionApiController
/// so JWT / session policies can align when Dairy connects to llionPlus.
/// </summary>
[Authorize]
public class DairyApiController : BaseApiController
{
}
