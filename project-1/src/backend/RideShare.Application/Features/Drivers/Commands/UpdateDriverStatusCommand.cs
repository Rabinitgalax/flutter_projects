using MediatR;
using RideShare.Application.Common.Interfaces;
using RideShare.Application.DTOs.Drivers;
using RideShare.Domain.Enums;
using Microsoft.EntityFrameworkCore;

namespace RideShare.Application.Features.Drivers.Commands;

public record UpdateDriverStatusCommand(Guid UserId, UpdateDriverStatusRequest Request) : IRequest<bool>;

public class UpdateDriverStatusCommandHandler : IRequestHandler<UpdateDriverStatusCommand, bool>
{
    private readonly IApplicationDbContext _context;

    public UpdateDriverStatusCommandHandler(IApplicationDbContext context)
    {
        _context = context;
    }

    public async Task<bool> Handle(UpdateDriverStatusCommand command, CancellationToken cancellationToken)
    {
        var driver = await _context.Drivers
            .FirstOrDefaultAsync(d => d.UserId == command.UserId, cancellationToken);

        if (driver == null) throw new Exception("Driver not found");

        driver.IsOnline = command.Request.IsOnline;
        driver.Status = command.Request.IsOnline ? DriverStatus.Online : DriverStatus.Offline;

        await _context.SaveChangesAsync(cancellationToken);
        return true;
    }
}
