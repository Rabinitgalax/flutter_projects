# 2. Database Design

## Database Selection
*   **Primary DB**: PostgreSQL 16+
*   **Spatial Extension**: PostGIS (Essential for performant `ST_DWithin` queries).

## Normalized Schema

### 1. Identity & Profiles

**Table: Users**
*   `Id` (UUID, PK)
*   `PhoneNumber` (VARCHAR, Unique, Indexed)
*   `Email` (VARCHAR, Unique)
*   `Name` (VARCHAR)
*   `ProfileImageUrl` (VARCHAR)
*   `Rating` (DECIMAL, e.g., 4.85)
*   `CreatedAt` (DATETIME)
*   `IsActive` (BOOL)

**Table: Drivers**
*   `Id` (UUID, PK)
*   `UserId` (UUID, FK -> Users.Id)
*   `LicenseNumber` (VARCHAR)
*   `IsOnline` (BOOL)
*   `CurrentLat` (DOUBLE)
*   `CurrentLng` (DOUBLE)
*   `CurrentLocation` (GEOGRAPHY Point) -> *Spatial Index*
*   `Status` (ENUM: Offline, Online, Busy)
*   `WalletBalance` (DECIMAL)

**Table: Vehicles**
*   `Id` (UUID, PK)
*   `DriverId` (UUID, FK -> Drivers.Id)
*   `Make` (VARCHAR, e.g., Toyota)
*   `Model` (VARCHAR, e.g., Prius)
*   `Year` (INT)
*   `PlateNumber` (VARCHAR)
*   `Color` (VARCHAR)
*   `VehicleType` (ENUM: Standard, Premium, XL)

**Table: DriverDocuments**
*   `Id` (UUID, PK)
*   `DriverId` (UUID, FK -> Drivers.Id)
*   `DocumentType` (ENUM: License, Insurance, Registration)
*   `FileUrl` (VARCHAR)
*   `Status` (ENUM: Pending, Approved, Rejected)
*   `ExpiryDate` (DATE)

### 2. Rides & Matching

**Table: RideRequests**
*   `Id` (UUID, PK)
*   `UserId` (UUID, FK -> Users.Id)
*   `PickupLat` (DOUBLE)
*   `PickupLng` (DOUBLE)
*   `PickupAddress` (VARCHAR)
*   `DropoffLat` (DOUBLE)
*   `DropoffLng` (DOUBLE)
*   `DropoffAddress` (VARCHAR)
*   `RequestTime` (DATETIME)
*   `EstimatedFare` (DECIMAL)
*   `RideType` (ENUM)
*   `Status` (ENUM: Searching, Accepted, Arrived, InProgress, Completed, Cancelled)
*   `DriverId` (UUID, FK -> Drivers.Id, Nullable)
*   `ActualFare` (DECIMAL, Nullable)
*   `PaymentStatus` (ENUM: Pending, Paid)

**Table: RideAssignments** (For audit/history of attempts)
*   `Id` (UUID, PK)
*   `RideRequestId` (UUID, FK -> RideRequests.Id)
*   `DriverId` (UUID, FK -> Drivers.Id)
*   `Status` (ENUM: Offered, Rejected, Accepted, Timeout)
*   `Timestamp` (DATETIME)

**Table: RideTracking** (Route History)
*   `Id` (BIGINT, PK)
*   `RideId` (UUID, FK -> RideRequests.Id)
*   `Lat` (DOUBLE)
*   `Lng` (DOUBLE)
*   `Timestamp` (DATETIME)
*   *Note: For high freq data, consider TimescaleDB or just storing simplified path string in main ride table.*

### 3. Financials

**Table: Wallets**
*   `Id` (UUID, PK)
*   `UserId` (UUID, FK -> Users.Id) - *Covers both User and Driver roles via User table*
*   `Balance` (DECIMAL)
*   `Currency` (VARCHAR, e.g., USD)

**Table: Transactions**
*   `Id` (UUID, PK)
*   `WalletId` (UUID, FK -> Wallets.Id)
*   `Type` (ENUM: TopUp, RidePayment, DriverEarnings, Refund)
*   `Amount` (DECIMAL)
*   `ReferenceId` (VARCHAR) - *e.g., Stripe PaymentIntentId*
*   `RideId` (UUID, FK -> RideRequests.Id, Nullable)
*   `CreatedAt` (DATETIME)

**Table: DriverPayouts**
*   `Id` (UUID, PK)
*   `DriverId` (UUID, FK -> Drivers.Id)
*   `Amount` (DECIMAL)
*   `Status` (ENUM: Requested, Processed, Failed)
*   `ProcessedAt` (DATETIME)

### 4. Admin & Marketing

**Table: PromoCodes**
*   `Code` (VARCHAR, PK)
*   `DiscountType` (ENUM: Percentage, Fixed)
*   `Value` (DECIMAL)
*   `MaxDiscount` (DECIMAL)
*   `ExpiryDate` (DATETIME)
*   `UsageLimit` (INT)
*   `UsedCount` (INT)

**Table: SupportTickets**
*   `Id` (UUID, PK)
*   `UserId` (UUID)
*   `RideId` (UUID, Nullable)
*   `Subject` (VARCHAR)
*   `Status` (ENUM: Open, Resolved)
*   `Priority` (ENUM: Low, High)

**Table: SurgePricingRules**
*   `Id` (INT, PK)
*   `GeofencePolygon` (GEOGRAPHY Polygon)
*   `Multiplier` (DECIMAL)
*   `Reason` (VARCHAR)
*   `IsActive` (BOOL)

## Indexes & Performance

1.  **Geospatial**: `CREATE INDEX idx_drivers_location ON drivers USING GIST (current_location);`
2.  **Phone Numbers**: Unique Index on `Users.PhoneNumber`.
3.  **Ride History**: Index on `RideRequests.UserId` and `RideRequests.DriverId` for history queries.
4.  **Date Filtering**: Brin or B-Tree index on `RideRequests.RequestTime` for dashboard reporting.

## Relationships (ER Concept)
`User` (1) -- (1) `Wallet`
`User` (1) -- (0..1) `Driver`
`Driver` (1) -- (Many) `Vehicles`
`Driver` (1) -- (Many) `Documents`
`RideRequest` (Many) -- (1) `User` (Passenger)
`RideRequest` (Many) -- (0..1) `Driver`
`RideRequest` (1) -- (Many) `RideAssignments`
