# 9. Infrastructure, Security & DevOps

## 1. Background Workers

Heavy tasks are offloaded to background services (using Hangfire or MassTransit).

### Key Jobs
1.  **Payout Processing** (Daily/Weekly):
    *   Aggregate driver earnings.
    *   Initiate batch transfers via Stripe Connect/Razorpay Route.
2.  **Surge Recalculation** (Every 5 mins):
    *   Query active requests vs online drivers per geofence.
    *   Update `SurgePricingRules` in Redis/DB.
3.  **Ride Timeout Monitor**:
    *   Check for rides in "Searching" state > 5 mins -> Auto-cancel.
4.  **Notification Queue**:
    *   Process email/SMS sending asynchronously.

---

## 2. Security Guidelines

### Authentication
*   **JWT**: Short-lived (15 min). Signed with strong secret (HS256/RS256).
*   **Refresh Tokens**: Stored in DB (hashed) + HttpOnly Secure Cookie (for Web) / Secure Storage (Mobile).
*   **Rotation**: New refresh token issued on every use.

### Data Protection
*   **Encryption**:
    *   In-Transit: TLS 1.2+ required.
    *   At-Rest: AES-256 for PII (Personal Identifiable Information) in DB.
    *   Passwords: Never store. Use OTP flow primarily. If password needed, use Argon2id.
*   **SQL Injection**: Prevented by default using EF Core (Parameterized queries).

### Rate Limiting
*   Implement `AspNetCoreRateLimit`.
*   Limit `/auth/send-otp` to 3 per minute per IP to prevent SMS flooding costs.

---

## 3. Deployment Plan

### Containerization
*   **Backend**: Docker file based on `mcr.microsoft.com/dotnet/aspnet:8.0`.
*   **Mobile**: IPA/APK builds via CI.

### CI/CD Pipeline (GitHub Actions / Azure DevOps)
1.  **Commit**: Trigger build.
2.  **Test**: Run Unit & Integration Tests.
3.  **Build**: Create Docker Image.
4.  **Deploy**:
    *   *Dev*: Auto-deploy to Dev environment.
    *   *Prod*: Manual approval -> Deploy to Production Cluster.

### Cloud Architecture (AWS Example)
*   **Compute**: ECS Fargate (Serverless Containers) or EKS (Kubernetes) for Backend/Workers.
*   **Database**: RDS for PostgreSQL Multi-AZ.
*   **Cache**: ElastiCache for Redis.
*   **Storage**: S3 for Driver Documents/Profile Pics.
*   **Load Balancer**: ALB with WAF (Web Application Firewall).

### Scaling
*   **Horizontal**: Auto-scale ECS tasks based on CPU/RAM usage.
*   **Database**: Read Replicas for heavy read operations (Analytics/History).
