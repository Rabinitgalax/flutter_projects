using RideShare.Domain.Enums;

namespace RideShare.Application.DTOs.Drivers;

public record OnboardDriverRequest(string LicenseNumber, string? VehiclePlate, string? VehicleModel); // Simplified for MVP
public record UpdateDriverStatusRequest(bool IsOnline);
public record DriverDto(Guid Id, Guid UserId, string Name, bool IsOnline, DriverStatus Status, double? CurrentLat, double? CurrentLng);
public record VehicleDto(Guid Id, string Make, string Model, string PlateNumber, VehicleType Type);
