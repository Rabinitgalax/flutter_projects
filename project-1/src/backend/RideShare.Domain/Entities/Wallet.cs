using RideShare.Domain.Common;
using RideShare.Domain.Enums;
using System.Collections.Generic;

namespace RideShare.Domain.Entities;

public class Wallet : BaseEntity, IAggregateRoot
{
    public Guid UserId { get; set; }
    public decimal Balance { get; set; }
    public string Currency { get; set; } = "USD";
    
    public virtual User User { get; set; } = null!;
    public virtual ICollection<Transaction> Transactions { get; set; } = new List<Transaction>();
}

public class Transaction : BaseEntity
{
    public Guid WalletId { get; set; }
    public TransactionType Type { get; set; }
    public decimal Amount { get; set; }
    public string? ReferenceId { get; set; }
    public Guid? RideId { get; set; }
    
    public virtual Wallet Wallet { get; set; } = null!;
}

public class DriverPayout : BaseEntity
{
    public Guid DriverId { get; set; }
    public decimal Amount { get; set; }
    public PaymentStatus Status { get; set; }
    public DateTime? ProcessedAt { get; set; }
    
    public virtual Driver Driver { get; set; } = null!;
}
