# 6. Real-Time System (SignalR)

## Overview
SignalR is used for low-latency bidirectional communication.

## Hub Design: `RideHub`

### Groups Strategy
1.  **`Driver_{DriverId}`**: Target specific driver (e.g., "New Ride Request").
2.  **`User_{UserId}`**: Target specific user (e.g., "Driver Arrived").
3.  **`Ride_{RideId}`**: Shared context for a live ride (chat, status updates).
4.  **`Geo_{Geohash}`**: (Optional) For broadcasting to drivers in a specific area (e.g., "Surge Active here").

### Events

#### Server -> Client (Push)
*   **`RideRequestReceived`** (To Driver): Payload `{ rideId, pickup, dropoff, fare }`.
*   **`RideStatusUpdated`** (To User): Payload `{ status, driverLocation }`.
*   **`DriverLocationUpdated`** (To User): Payload `{ lat, lng, bearing }`.
*   **`NotificationReceived`**: Generic notification wrapper.

#### Client -> Server (Invoke)
*   **`UpdateLocation`** (From Driver): `{ lat, lng, bearing, speed }`.
    *   *Action*: Update Redis cache, broadcast to assigned User if in ride.
*   **`JoinRideGroup`**: `{ rideId }`.

---

## Technical Considerations
*   **Redis Backplane**: Required for horizontal scaling of backend nodes.
*   **Heartbeat**: Clients must handle reconnection automatically (Exponential backoff).
*   **Protocol**: MessagePack (faster/smaller) preferred over JSON for location streams.
