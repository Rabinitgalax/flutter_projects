using RideShare.Domain.Entities;

namespace RideShare.Application.Common.Interfaces;

public interface IPaymentService
{
    Task<string> CreatePaymentIntentAsync(decimal amount, string currency, string description);
    Task<bool> VerifyPaymentAsync(string paymentId);
    Task ProcessRefundAsync(string paymentId);
}
