using Microsoft.EntityFrameworkCore;
using RideShare.Application.Common.Interfaces;
using RideShare.Domain.Entities;
using RideShare.Domain.Enums;
using NetTopologySuite.Geometries;

namespace RideShare.Infrastructure.Services;

public class MatchingService : IMatchingService
{
    private readonly IApplicationDbContext _context;
    private readonly INotificationService _notificationService;

    public MatchingService(IApplicationDbContext context, INotificationService notificationService)
    {
        _context = context;
        _notificationService = notificationService;
    }

    public async Task<IEnumerable<Driver>> FindNearbyDriversAsync(Point pickupLocation, double radiusKm)
    {
        double radiusMeters = radiusKm * 1000;

        var availableDrivers = await _context.Drivers
            .Where(d => d.Status == DriverStatus.Online 
                     && d.IsOnline 
                     && d.CurrentLocation != null
                     && d.CurrentLocation.IsWithinDistance(pickupLocation, radiusMeters)) 
            .OrderBy(d => d.CurrentLocation!.Distance(pickupLocation))
            .Take(5)
            .ToListAsync();

        return availableDrivers;
    }

    public async Task MatchDriverAsync(Guid rideRequestId)
    {
        var ride = await _context.RideRequests
            .Include(r => r.User)
            .FirstOrDefaultAsync(r => r.Id == rideRequestId);

        if (ride == null || ride.Status != RideStatus.Searching) return;

        var drivers = await FindNearbyDriversAsync(ride.PickupLocation, 5.0);

        foreach (var driver in drivers)
        {
            await _notificationService.NotifyDriverJobAsync(driver.UserId, new 
            {
                RideId = ride.Id,
                Pickup = ride.PickupAddress,
                Dropoff = ride.DropoffAddress,
                Fare = ride.EstimatedFare
            });
        }
    }
}
