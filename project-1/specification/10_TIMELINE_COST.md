# 10. Planning & Estimation

## 1. Project Timeline (16 Weeks)

**Phase 1: Foundation (Weeks 1-3)**
*   Setup Clean Architecture Backend.
*   Database Schema Implementation.
*   Auth Module (Backend + Mobile UI).
*   Project Skeleton for User/Driver apps.

**Phase 2: Core Loop (Weeks 4-8)**
*   Map integration (User: View, Driver: Location Update).
*   Search & Matching Algorithm (Backend).
*   Ride Request Flow (SignalR wiring).
*   Basic "Happy Path": Request -> Accept -> Start -> End.

**Phase 3: Financials & Admin (Weeks 9-11)**
*   Stripe Integration (Payments, Wallets).
*   Driver Payout Logic.
*   Admin Dashboard (Driver Approvals, Ride List).

**Phase 4: Polish & Advanced Features (Weeks 12-14)**
*   Surge Pricing Logic.
*   Chat/Call features.
*   Push Notifications.
*   Handling Edge Cases (Cancellations, Timeouts).

**Phase 5: Testing & Deployment (Weeks 15-16)**
*   Load Testing (SignalR limits).
*   UAT (User Acceptance Testing).
*   App Store / Play Store Submission.
*   Production Deployment.

---

## 2. Cost Estimation (Monthly Ops)

*Estimates based on ~10k Monthly Active Users (MAU)*

### Infrastructure (Cloud - AWS/Azure)
*   **App Servers (2x instances)**: $60/mo
*   **Database (Managed Postgres)**: $100/mo
*   **Redis (Managed)**: $40/mo
*   **Storage (S3)**: $10/mo
*   **Load Balancer**: $20/mo
*   **Total Infra**: ~$230/mo

### Third-Party APIs (Variable)
*   **Google Maps Platform**:
    *   *Costly*. Optimizations needed (Session tokens).
    *   Est: $500 - $1000/mo (can vary wildly).
*   **SMS (Twilio/SNS)**:
    *   $0.01 per OTP. 10k users * 3 OTPs = $300/mo.
*   **Payments (Stripe)**:
    *   Pay-as-you-go (2.9% + 30¢ per transaction). Passed to user usually.

### Development Cost (One-time)
*   High variability. For a team of:
    *   1 Backend Dev
    *   1 Mobile Dev (Flutter)
    *   1 Frontend Dev (Admin)
    *   1 QA
*   4 months @ Market rates.
