using MediatR;
using RideShare.Application.Common.Interfaces;
using RideShare.Application.DTOs.Rides;
using RideShare.Domain.Entities;
using RideShare.Domain.Enums;
using NetTopologySuite.Geometries;
using System.Threading;
using System.Threading.Tasks;

namespace RideShare.Application.Features.Rides.Commands;

public record RequestRideCommand(Guid UserId, CreateRideRequest Request) : IRequest<RideDto>;

public class RequestRideCommandHandler : IRequestHandler<RequestRideCommand, RideDto>
{
    private readonly IApplicationDbContext _context;
    private readonly IPricingService _pricingService;

    public RequestRideCommandHandler(IApplicationDbContext context, IPricingService pricingService)
    {
        _context = context;
        _pricingService = pricingService;
    }

    public async Task<RideDto> Handle(RequestRideCommand command, CancellationToken cancellationToken)
    {
        var req = command.Request;
        
        var pickupPoint = new Point(req.PickupLng, req.PickupLat) { SRID = 4326 };
        var dropoffPoint = new Point(req.DropoffLng, req.DropoffLat) { SRID = 4326 };
        
        var estimatedFare = _pricingService.CalculateFare(pickupPoint, dropoffPoint, req.RideType);
        
        var rideRequest = new RideRequest
        {
            UserId = command.UserId,
            PickupLocation = pickupPoint,
            PickupAddress = req.PickupAddress,
            DropoffLocation = dropoffPoint,
            DropoffAddress = req.DropoffAddress,
            RequestTime = DateTime.UtcNow,
            Status = RideStatus.Searching,
            RideType = req.RideType,
            EstimatedFare = estimatedFare,
            PaymentStatus = PaymentStatus.Pending
        };
        
        _context.RideRequests.Add(rideRequest);
        await _context.SaveChangesAsync(cancellationToken);
        
        // TODO: Trigger Matching Engine (via SignalR or Background Job)
        
        return new RideDto(
            rideRequest.Id,
            rideRequest.UserId,
            null,
            rideRequest.PickupAddress,
            rideRequest.DropoffAddress,
            rideRequest.EstimatedFare,
            rideRequest.Status,
            rideRequest.RequestTime
        );
    }
}
