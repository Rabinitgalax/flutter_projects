using RideShare.Domain.Common;
using RideShare.Domain.Enums;
using System.Collections.Generic;
using NetTopologySuite.Geometries; // Requires NTS

namespace RideShare.Domain.Entities;

public class Driver : BaseEntity, IAggregateRoot
{
    public Guid UserId { get; set; }
    public virtual User User { get; set; } = null!; // Link to base user
    
    public string LicenseNumber { get; set; } = string.Empty;
    public bool IsOnline { get; set; }
    public DriverStatus Status { get; set; }
    
    // Spatial Location
    public Point? CurrentLocation { get; set; }
    public DateTime? LastLocationUpdate { get; set; }
    
    // Navigation
    public virtual ICollection<Vehicle> Vehicles { get; set; } = new List<Vehicle>();
    public virtual ICollection<DriverDocument> Documents { get; set; } = new List<DriverDocument>();
    public virtual ICollection<RideAssignment> Assignments { get; set; } = new List<RideAssignment>();
    public virtual ICollection<DriverPayout> Payouts { get; set; } = new List<DriverPayout>();
}

public class Vehicle : BaseEntity
{
    public Guid DriverId { get; set; }
    public string Make { get; set; } = string.Empty;
    public string Model { get; set; } = string.Empty;
    public string PlateNumber { get; set; } = string.Empty;
    public string Color { get; set; } = string.Empty;
    public VehicleType Type { get; set; }
    
    public virtual Driver Driver { get; set; } = null!;
}

public class DriverDocument : BaseEntity
{
    public Guid DriverId { get; set; }
    public string DocumentType { get; set; } = string.Empty;
    public string FileUrl { get; set; } = string.Empty;
    public DocumentStatus Status { get; set; }
    public DateTime? ExpiryDate { get; set; }
}
