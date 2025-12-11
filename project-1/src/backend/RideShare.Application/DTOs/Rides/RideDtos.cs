using RideShare.Domain.Enums;
using RideShare.Domain.Entities; // for vehicle type logic if needed, ideally keep pure DTO

namespace RideShare.Application.DTOs.Rides;

public record CreateRideRequest(
    double PickupLat, double PickupLng, string PickupAddress,
    double DropoffLat, double DropoffLng, string DropoffAddress,
    VehicleType RideType
);

public record RideDto(
    Guid RideId,
    Guid UserId,
    Guid? DriverId,
    string PickupAddress,
    string DropoffAddress,
    decimal EstimatedFare,
    RideStatus Status,
    DateTime RequestTime
);
