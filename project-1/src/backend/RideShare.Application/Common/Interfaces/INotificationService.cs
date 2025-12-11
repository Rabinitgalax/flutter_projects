namespace RideShare.Application.Common.Interfaces;

public interface INotificationService
{
    Task NotifyDriverJobAsync(Guid driverId, object jobData);
}
