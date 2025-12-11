using RideShare.Domain.Entities;
using NetTopologySuite.Geometries;

namespace RideShare.Application.Common.Interfaces;

public interface IMatchingService
{
    Task<IEnumerable<Driver>> FindNearbyDriversAsync(Point pickupLocation, double radiusKm);
    Task MatchDriverAsync(Guid rideRequestId);
}
