using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using RideShare.Application.DTOs.Rides;
using RideShare.Application.Features.Rides.Commands;
using System.Security.Claims;

namespace RideShare.WebApi.Controllers;

[Authorize]
[ApiController]
[Route("api/[controller]")]
public class RidesController : ControllerBase
{
    private readonly IMediator _mediator;

    public RidesController(IMediator mediator)
    {
        _mediator = mediator;
    }

    [HttpPost("request")]
    public async Task<ActionResult<RideDto>> RequestRide(CreateRideRequest request)
    {
        var paramsUserId = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (paramsUserId == null) return Unauthorized(); // Should ensure userId is present
        
        var userId = Guid.Parse(paramsUserId);
        var result = await _mediator.Send(new RequestRideCommand(userId, request));
        return Ok(result);
    }
}
