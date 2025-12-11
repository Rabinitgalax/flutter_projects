# 1. System Overview

## High-Level Architecture

The system is designed as a micro-modular monolithic or microservices-ready architecture, centered around a robust .NET 8 WebAPI backend, communicating with mobile clients (Flutter) and a web admin panel. Real-time updates are handled via SignalR, and heavy processing is offloaded to background workers.

### Core Components

1.  **Flutter User App (iOS/Android)**
    *   **Role**: Booking rides, tracking, payments, history.
    *   **Tech**: Flutter, Riverpod, Dio, Google Maps SDK.
2.  **Flutter Driver App (iOS/Android)**
    *   **Role**: Receiving requests, navigation, earnings, status management.
    *   **Tech**: Flutter, Riverpod, Dio, Google Maps SDK, Background Geolocation.
3.  **Backend API (C# .NET 8)**
    *   **Role**: Core logic, auth, state management, matching, pricing.
    *   **Tech**: ASP.NET Core WebAPI, Entity Framework Core, MediaR (optional for CQRS), MassTransit (if needed for queues).
4.  **Admin Panel (React/Angular/Blazor)**
    *   **Role**: Monitoring, approvals, dispute resolution, financial reporting.
    *   **Tech**: React or Blazor WebAssembly.
5.  **SignalR Hub (Real-time)**
    *   **Role**: Live driver locations, ride status updates (Searching -> Assigned -> Arrived -> Started -> Ended).
    *   **Tech**: ASP.NET Core SignalR (Redis backplane for scaling).
6.  **Database**
    *   **Role**: Persistent storage.
    *   **Tech**: PostgreSQL (PostGIS for geo-queries) or SQL Server (Spatial Types). *Recommendation: PostgreSQL for superior GIS support.*
7.  **Background Workers**
    *   **Role**: Payout processing, surge pricing calculation, ride timeout management.
    *   **Tech**: .NET Hosted Services / Hangfire.
8.  **External Services**
    *   **Payments**: Stripe / Razorpay.
    *   **Maps**: Google Maps Platform (Directions, Places, Geocoding).
    *   **Notifications**: Firebase (FCM) for push, Twilio/SendGrid for SMS/Email.

### Architecture Diagram (Conceptual)

```mermaid
graph TD
    UserApp[Flutter User App] -->|HTTPS/REST| Gateway[API Gateway / Load Balancer]
    DriverApp[Flutter Driver App] -->|HTTPS/REST| Gateway
    DriverApp -->|WebSocket| SignalR[SignalR Hub]
    UserApp -->|WebSocket| SignalR
    AdminPanel[Admin Panel] -->|HTTPS/REST| Gateway

    Gateway --> API[Core Backend API (.NET 8)]
    
    API --> DB[(PostgreSQL + PostGIS)]
    API --> Redis[Redis Cache & Pub/Sub]
    
    API --> Workers[Background Workers]
    Workers --> DB
    
    API --> Maps[Google Maps API]
    API --> Pmt[Payment Gateway]
    API --> Notif[FCM / SMS]
    
    SignalR -.-> Redis
```

## Modules & Data Flow

### 1. Authentication Module
*   **Flow**: User enters phone -> SMS OTP -> Verify -> Generate JWT (Access + Refresh).
*   **Data**: `IdentityUser`, `RefreshTokens`.

### 2. Ride Management Module
*   **Flow**: User requests ride (Pickup/Dropoff) -> System calculates ETA/Price -> Matches nearest drivers -> Driver accepts -> Ride Creation.
*   **Data**: `RideRequest`, `RideAssignment`.

### 3. Tracking Module
*   **Flow**: Driver phone sends lat/long every 5s -> SignalR Hub -> Updates Redis -> Broadcasts to User.
*   **Data**: Ephemeral Geo-location (Redis), History (PostGIS).

### 4. Payment Module
*   **Flow**: Ride end -> Calculate total -> Charge Card/Wallet -> Add to Driver Wallet -> Create Payout Request.
*   **Data**: `Transactions`, `Wallets`, `Payouts`.
