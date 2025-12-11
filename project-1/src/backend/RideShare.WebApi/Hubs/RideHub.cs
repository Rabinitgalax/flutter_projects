using Microsoft.AspNetCore.SignalR;
using RideShare.Application.Common.Interfaces;
using System.Collections.Concurrent;

namespace RideShare.WebApi.Hubs;

public class RideHub : Hub
{
    // Basic in-memory tracking of connectionId -> userId
    // In production, use Redis or DB
    private static ConcurrentDictionary<string, string> _userConnections = new();

    public override Task OnConnectedAsync()
    {
        // var userId = Context.User?.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        // if (userId != null) Groups.AddToGroupAsync(Context.ConnectionId, $"User_{userId}");
        return base.OnConnectedAsync();
    }
    
    public async Task UpdateLocation(double lat, double lng)
    {
        // Receive driver location update
        // Broadcast to relevant parties (e.g. tracking user)
    }
}
