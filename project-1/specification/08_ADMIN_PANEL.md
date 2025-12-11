# 8. Admin Panel

## Tech Stack
*   **Framework**: React (Vite) or Next.js (or Angular per preference).
*   **UI Library**: Material UI or Ant Design (for complex tables).
*   **Charts**: Recharts / Chart.js.

## Key Modules

### 1. Dashboard
*   **Live Map**: View all online drivers (real-time).
*   **Stats**: Active Rides, Total Revenue Today, Online Drivers.

### 2. User Management
*   List users, view details, ban/suspend users.
*   View specific user ride history.

### 3. Driver Management
*   **Approvals**: View pending document uploads. Actions: Approve / Reject (with reason).
*   **Status**: Force offline (suspension).
*   **Payouts**: View requested payouts and mark as "Paid" (or integrate automated payouts).

### 4. Rides & Disputes
*   Master list of all rides (filterable by status, date).
*   Detail view: Map trace, timestamps, payments.
*   Refund button (Partial/Full).

### 5. Configuration
*   **Surge Pricing**: Set multipliers for specific geofences manually.
*   **Promo Codes**: Create new codes.
