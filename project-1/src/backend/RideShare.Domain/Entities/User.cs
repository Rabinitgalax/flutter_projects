using RideShare.Domain.Common;
using RideShare.Domain.Enums;
using System.Collections.Generic;

namespace RideShare.Domain.Entities;

public class User : BaseEntity, IAggregateRoot
{
    public string PhoneNumber { get; set; } = string.Empty;
    public string? Email { get; set; }
    public string Name { get; set; } = string.Empty;
    public string? ProfileImageUrl { get; set; }
    public decimal Rating { get; set; } = 5.0m;
    public bool IsActive { get; set; } = true;
    
    // Navigation Properties
    public virtual Wallet? Wallet { get; set; }
    public virtual ICollection<RideRequest> RideRequests { get; set; } = new List<RideRequest>();
}
