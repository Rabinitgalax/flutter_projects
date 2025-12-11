namespace RideShare.Domain.Enums;

public enum DriverStatus
{
    Offline = 0,
    Online = 1,
    Busy = 2
}

public enum RideStatus
{
    Searching = 0,
    Accepted = 1,
    Arrived = 2,
    InProgress = 3,
    Completed = 4,
    Cancelled = 5
}

public enum PaymentStatus
{
    Pending = 0,
    Paid = 1,
    Failed = 2
}

public enum VehicleType
{
    Standard = 0,
    Premium = 1,
    XL = 2,
    Bike = 3
}

public enum TransactionType
{
    TopUp = 0,
    RidePayment = 1,
    DriverEarnings = 2,
    Refund = 3
}

public enum DocumentStatus
{
    Pending = 0,
    Approved = 1,
    Rejected = 2
}
