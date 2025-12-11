# 3. Backend Specification (C# .NET 8)

## Architecture Style: Clean Architecture

The solution uses a **Clean Architecture** approach with **CQRS** (Command Query Responsibility Segregation) pattern using MediatR.

### Folder Structure

```text
/src
  /RideShare.Domain           # Enterprise logic & Entities (No dependencies)
    /Entities                 # User, Driver, Ride, Wallet
    /ValueObjects             # Location, Money
    /Interfaces               # Repository Interfaces
    /Events                   # Domain Events
    /Exceptions               # Domain Exceptions

  /RideShare.Application      # App Logic (Dep: Domain)
    /Common
      /Interfaces             # ICurrentUserService, IDateTime
      /Behaviors              # ValidationBehavior, LoggingBehavior
    /Features
      /Auth/Commands/Login
      /Rides/Commands/RequestRide
      /Rides/Queries/GetRideHistory
    /DTOs

  /RideShare.Infrastructure   # External concerns (Dep: Application)
    /Persistence              # EF Core Context, Migrations
    /Services                 # DateTimeService, EmailService
    /External                 # Stripe, GoogleMapsClient

  /RideShare.WebApi           # Entry Point (Dep: Application, Infrastructure)
    /Controllers
    /Middleware               # ErrorHandling, RateLimiting
    /Hubs                     # SignalR Hubs
    /Program.cs

  /RideShare.Workers          # Background Services
    /HostedServices           # MatchingWorker, PaymentWorker
```

## Key Components

### 1. Entities (Domain)
*   **BaseEntity**: `Id`, `CreatedAt`, `LastModifiedAt`
*   **User**: `AggregateRoot`
*   **Ride**: Methods `Accept()`, `Start()`, `Complete()` encapsulated to ensure state consistency.

### 2. DTOs (Application)
Request/Response models decoupled from Entities.
*   `CreateRideRequestDto`
*   `RideDetailsDto` (Mapped via AutoMapper/Mapster)

### 3. Repository Interfaces
*   `IRideRepository`
*   `IUserRepository`
*   `IDriverRepository`
Implementation in Infrastructure uses Entity Framework Core 8.

### 4. Use Cases (MediatR)
*   **Command**: `RequestRideCommand` -> `RequestRideCommandHandler`
*   **Query**: `GetNearbyDriversQuery` -> `GetNearbyDriversQueryHandler`

### 5. Middleware
*   **ExceptionMiddleware**: Global error handling, converts exceptions to standardized JSON responses.
*   **AuthMiddleware**: Validate JWT, extract User claims.
*   **LoggingMiddleware**: Use Serilog for structured logging.

### 6. Authentication
*   **JWT Bearer**: Access Token (15 mins) + Refresh Token (7 days).
*   **Flow**:
    1.  `/auth/login` returns Access + Refresh.
    2.  Client stores Refresh widely, Access in memory.
    3.  On 401, call `/auth/refresh`.

### 7. SignalR Hub Skeleton
```csharp
public class RideHub : Hub<IRideClient>
{
    public async Task UpdateLocation(double lat, double lng)
    {
        var driverId = Context.UserIdentifier;
        // Broadcast to user if in ride
        // Update Redis geo-state
    }
}

public interface IRideClient
{
    Task ReceiveLocationUpdate(double lat, double lng);
    Task RideStatusChanged(RideStatusDto status);
}
```

### 8. Payment Integration (Infrastructure)
*   Service: `IPaymentGateway`
*   Impl: `StripePaymentService`
*   Methods: `CreateCustomer`, `CreatePaymentIntent`, `CapturePayment`.
