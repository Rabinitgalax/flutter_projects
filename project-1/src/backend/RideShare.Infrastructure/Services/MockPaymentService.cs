using RideShare.Application.Common.Interfaces;

namespace RideShare.Infrastructure.Services;

public class MockPaymentService : IPaymentService
{
    public Task<string> CreatePaymentIntentAsync(decimal amount, string currency, string description)
    {
        // Simulate creating a payment intent with a provider (e.g., Stripe)
        return Task.FromResult($"pi_mock_{Guid.NewGuid().ToString("N")}");
    }

    public Task ProcessRefundAsync(string paymentId)
    {
        return Task.CompletedTask;
    }

    public Task<bool> VerifyPaymentAsync(string paymentId)
    {
        return Task.FromResult(true);
    }
}
