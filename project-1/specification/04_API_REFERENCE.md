# 4. API Reference

All endpoints prefixed with `/api/v1`.
Responses wrapped in `ApiResponse<T>`.

## 1. Authentication (`/auth`)
*   `POST /register`
    *   Req: `{ phone, name, email, role }`
    *   Res: `{ result: "OTP Sent" }`
*   `POST /login`
    *   Req: `{ phone, otp }`
    *   Res: `{ accessToken, refreshToken, userProfile }`
*   `POST /refresh-token`
    *   Req: `{ refreshToken }`
    *   Res: `{ accessToken, refreshToken }`
*   `POST /logout`

## 2. User Profile (`/users`)
*   `GET /me` - Get profile details.
*   `PUT /me` - Update profile.
*   `GET /history` - Get ride history (paged).
*   `POST /favorites` - Add favorite location.

## 3. Driver Management (`/drivers`)
*   `POST /onboarding` - Submit documents.
*   `POST /vehicles` - Add vehicle.
*   `PATCH /status`
    *   Req: `{ status: "Online" | "Offline" }`
*   `GET /earnings` - Daily/Weekly earnings.

## 4. Ride Operations (`/rides`)
*   `POST /estimate`
    *   Req: `{ pickup: {lat,lng}, dropoff: {lat,lng} }`
    *   Res: `{ estimatedFare, distance, duration, polyline }`
*   `POST /request`
    *   Req: `{ pickup, dropoff, type }`
    *   Res: `{ rideId, status: "Searching" }`
*   `POST /{id}/accept` (Driver)
    *   Req: `{ driverLocation }`
*   `POST /{id}/start` (Driver)
    *   Req: `{ otp }` (Optional: User provides OTP to start).
*   `POST /{id}/end` (Driver)
*   `POST /{id}/cancel`
    *   Req: `{ reason }`
*   `GET /{id}/live` - Get current status.

## 5. Payments (`/payments`)
*   `POST /intent` - Create Stripe PaymentIntent for a ride.
*   `POST /webhook` - Handle Stripe callbacks.
*   `POST /wallet/recharge`
*   `GET /wallet/balance`

## 6. Admin (`/admin`)
*   `GET /dashboard/stats` - Rides count, revenue.
*   `GET /drivers/pending` - List drivers waiting approval.
*   `POST /drivers/{id}/approve`
*   `GET /rides` - Global ride search.
*   `POST /promocodes`
*   `POST /config/surge` - Update dynamic pricing rules.
