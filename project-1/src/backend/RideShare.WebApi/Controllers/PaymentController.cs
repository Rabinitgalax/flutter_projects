using Microsoft.AspNetCore.Mvc;
using RideShare.Application.Common.Interfaces;

namespace RideShare.WebApi.Controllers;

[ApiController]
[Route("api/[controller]")]
public class PaymentController : ControllerBase
{
    private readonly IPaymentService _paymentService;

    public PaymentController(IPaymentService paymentService)
    {
        _paymentService = paymentService;
    }

    [HttpPost("webhook")]
    public async Task<IActionResult> HandleWebhook()
    {
        // In a real implementation, read the stream
        // Verify signature (Stripe-Signature)
        // Handle event (payment_intent.succeeded)
        
        using var reader = new StreamReader(HttpContext.Request.Body);
        var json = await reader.ReadToEndAsync();
        
        // Simulating success
        return Ok();
    }
}
