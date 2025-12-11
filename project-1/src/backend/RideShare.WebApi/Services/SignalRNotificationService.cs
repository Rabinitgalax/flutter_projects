using Microsoft.AspNetCore.SignalR;
using RideShare.Application.Common.Interfaces;
using RideShare.WebApi.Hubs;

namespace RideShare.WebApi.Services;

public class SignalRNotificationService : INotificationService
{
    private readonly IHubContext<RideHub> _hubContext;

    public SignalRNotificationService(IHubContext<RideHub> hubContext)
    {
        _hubContext = hubContext;
    }

    public async Task NotifyDriverJobAsync(Guid driverId, object jobData)
    {
        await _hubContext.Clients.Group($"Driver_{driverId}")
            .SendAsync("RideRequested", jobData);
    }
}
