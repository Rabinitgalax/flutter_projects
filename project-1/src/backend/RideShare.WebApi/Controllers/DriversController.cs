using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using RideShare.Application.DTOs.Drivers;
using RideShare.Application.Features.Drivers.Commands;
using System.Security.Claims;

namespace RideShare.WebApi.Controllers;

[Authorize]
[ApiController]
[Route("api/[controller]")]
public class DriversController : ControllerBase
{
    private readonly IMediator _mediator;

    public DriversController(IMediator mediator)
    {
        _mediator = mediator;
    }

    [HttpPost("onboard")]
    public async Task<ActionResult<DriverDto>> Onboard(OnboardDriverRequest request)
    {
        var userId = GetUserId();
        var result = await _mediator.Send(new OnboardDriverCommand(userId, request));
        return Ok(result);
    }

    [HttpPost("status")]
    public async Task<ActionResult> UpdateStatus(UpdateDriverStatusRequest request)
    {
        var userId = GetUserId();
        await _mediator.Send(new UpdateDriverStatusCommand(userId, request));
        return Ok();
    }

    private Guid GetUserId()
    {
        var idClaim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (idClaim == null) throw new UnauthorizedAccessException();
        return Guid.Parse(idClaim);
    }
}
