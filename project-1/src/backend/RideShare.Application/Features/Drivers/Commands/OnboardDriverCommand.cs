using MediatR;
using RideShare.Application.Common.Interfaces;
using RideShare.Application.DTOs.Drivers;
using RideShare.Domain.Entities;
using RideShare.Domain.Enums;
using Microsoft.EntityFrameworkCore;

namespace RideShare.Application.Features.Drivers.Commands;

public record OnboardDriverCommand(Guid UserId, OnboardDriverRequest Request) : IRequest<DriverDto>;

public class OnboardDriverCommandHandler : IRequestHandler<OnboardDriverCommand, DriverDto>
{
    private readonly IApplicationDbContext _context;

    public OnboardDriverCommandHandler(IApplicationDbContext context)
    {
        _context = context;
    }

    public async Task<DriverDto> Handle(OnboardDriverCommand command, CancellationToken cancellationToken)
    {
        var request = command.Request;

        // Check if user is already a driver
        var existingDriver = await _context.Drivers
            .FirstOrDefaultAsync(d => d.UserId == command.UserId, cancellationToken);

        if (existingDriver != null)
        {
             // Update logic or throw
             // For simplicity, just return existing
             var user = await _context.Users.FindAsync(new object[] { command.UserId }, cancellationToken);
             return new DriverDto(existingDriver.Id, existingDriver.UserId, user?.Name ?? "Unknown", existingDriver.IsOnline, existingDriver.Status, existingDriver.CurrentLocation?.Y, existingDriver.CurrentLocation?.X);
        }

        var driver = new Driver
        {
            UserId = command.UserId,
            LicenseNumber = request.LicenseNumber,
            Status = DriverStatus.Offline,
            IsOnline = false
        };
        
        // Add vehicles if provided (simplified)
        if (!string.IsNullOrEmpty(request.VehiclePlate))
        {
            driver.Vehicles.Add(new Vehicle
            {
                PlateNumber = request.VehiclePlate,
                Model = request.VehicleModel ?? "Unknown",
                Make = "Generic",
                Color = "White",
                Type = VehicleType.Standard
            });
        }

        _context.Drivers.Add(driver);
        await _context.SaveChangesAsync(cancellationToken);

        var userEntity = await _context.Users.FindAsync(new object[] { command.UserId }, cancellationToken);

        return new DriverDto(driver.Id, driver.UserId, userEntity?.Name ?? "Unknown", driver.IsOnline, driver.Status, null, null);
    }
}
