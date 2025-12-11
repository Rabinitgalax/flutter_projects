using RideShare.Domain.Common;
using RideShare.Domain.Enums;
using NetTopologySuite.Geometries;

namespace RideShare.Domain.Entities;

public class RideRequest : BaseEntity, IAggregateRoot
{
    public Guid UserId { get; set; }
    public Guid? DriverId { get; set; }
    
    // Pickup/Dropoff
    public Point PickupLocation { get; set; } = null!;
    public string PickupAddress { get; set; } = string.Empty;
    public Point DropoffLocation { get; set; } = null!;
    public string DropoffAddress { get; set; } = string.Empty;
    
    public DateTime RequestTime { get; set; }
    public DateTime? StartTime { get; set; }
    public DateTime? EndTime { get; set; }
    
    public RideStatus Status { get; set; }
    public VehicleType RideType { get; set; }
    
    // Fares
    public decimal EstimatedFare { get; set; }
    public decimal? ActualFare { get; set; }
    public PaymentStatus PaymentStatus { get; set; }
    
    // Navigation
    public virtual User User { get; set; } = null!;
    public virtual Driver? Driver { get; set; }
    public virtual ICollection<RideAssignment> Assignments { get; set; } = new List<RideAssignment>();
    public virtual ICollection<RideTracking> TrackingPoints { get; set; } = new List<RideTracking>();
}

public class RideAssignment : BaseEntity
{
    public Guid RideRequestId { get; set; }
    public Guid DriverId { get; set; }
    public RideStatus Status { get; set; } // Offered, Rejected, Accepted (mapped to simplified enum or specific)
    public DateTime Timestamp { get; set; } = DateTime.UtcNow;
    
    public virtual RideRequest RideRequest { get; set; } = null!;
    public virtual Driver Driver { get; set; } = null!;
}

// Optimization: RideTracking might be better in a time-series DB or specialized table, 
// strictly simplified here for EF Core.
public class RideTracking : BaseEntity 
{
    public Guid RideRequestId { get; set; }
    public Point Location { get; set; } = null!;
    public DateTime Timestamp { get; set; }
}
