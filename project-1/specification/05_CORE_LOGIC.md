# 5. Core Logic & Algorithms

## 1. Matching Algorithm

The matching system is the heart of the platform. It must be fast, fair, and scalable.

### Strategy: Expanded Ring Search
1.  **Initial Radius**: Find available drivers within 1km (using Redis GEO logic).
2.  **Ranking**: Score drivers based on:
    *   Distance (lower is better).
    *   Rating (higher is better).
    *   Acceptance Rate (higher is better).
    *   *Score = (DistanceWt * Dist) + (RatingWt * Rating)*
3.  **Assignment**: Send request to the Top 1 driver.
4.  **Timeout**: Wait 15-20 seconds.
5.  **Rejection/Timeout Handling**: If no response, pick the next best driver.
6.  **Expansion**: If no drivers in 1km, expand to 3km, then 5km.
7.  **Failure**: If no drivers after max attempts, return "No Drivers Available".

### Concurrency
*   We use **Redis Distributed Locks** (RedLock) on the `RideId` and `DriverId` to ensure a driver does not get two simultaneous requests and a ride isn't assigned to two drivers.

### Tech Stack
*   **Redis Geocoding**: `GEOADD drivers <lng> <lat> <driverId>` / `GEORADIUS`.

---

## 2. Pricing Engine

The price is dynamic, calculated at request time.

### Formula
$$TotalFare = (Base + (Dist \times RateKm) + (Time \times RateMin)) \times Surge \times Tax$$

### Parameters
1.  **Base Fare**: Fixed cost to start (e.g., $2.00).
2.  **Rate per Km**: e.g., $1.00/km.
3.  **Rate per Min**: e.g., $0.20/min (Traffic compensation).
4.  **Minimum Fare**: Floor price (e.g., $5.00). If Total < Min, Price = Min.
5.  **Surge Multiplier (Dynamic)**:
    *   Calculated every 5 mins per geofence.
    *   *Surge = Demand (Active Requests) / Supply (Online Drivers)*.
    *   Capped at 3.0x.
6.  **Access Fees / Tax**: Fixed platform fee (e.g., 20%) + Gov Tax.

### Promo Codes
*   **Percentage**: `Fare = Fare * (1 - 0.20)` (Max cap applied).
*   **Flat**: `Fare = Fare - 5.00`.
