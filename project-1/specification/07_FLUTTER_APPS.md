# 7. Flutter Mobile Apps (User + Driver)

## Architecture: Clean Architecture + Riverpod

We will maintain two separate apps (or distinct flavors) sharing a `packages/common` folder.

### Folder Structure
```text
/lib
  /core
    /api              # Dio client, Interceptors
    /constants        # App strings, styles
    /errors           # Failures, Exception handlers
    /utils            # Date formatting, validators
    /router           # GoRouter configuration
  /features
    /auth             # Login, OTP, Register
      /data           # Repositories, DataSources
      /domain         # Entities, UseCases
      /presentation   # Providers (Riverpod), Widgets, Screens
    /map              # Google Maps logic
    /ride             # Ride flow logic
  /shared             # Reusable widgets (Buttons, TextFields)
```

## Tech Stack
*   **State Management**: Riverpod (for compile-time safe dependency injection).
*   **Networking**: Dio (with Interceptors for JWT Refresh).
*   **Navigation**: GoRouter.
*   **Maps**: `google_maps_flutter` + `flutter_polyline_points`.
*   **Location**: `geolocator` (Foreground) + `flutter_background_geolocation` (Driver background tracking - *Paid* or `background_locator_2` - *Free*).
*   **Storage**: `flutter_secure_storage` (Tokens) + `hive` (Cache).

## User App Screens
1.  **Splash / Onboarding**: Logo, permission requests.
2.  **Login / OTP**: Phone number input -> SMS verify.
3.  **Home / Map**:
    *   Full screen Google Map.
    *   Current location marker.
    *   "Where to?" search bar.
4.  **Search Destination**: Autocomplete API list.
5.  **Ride Selection**: Bottom sheet showing Vehicle Types (Standard, Premium) + ETA + Price.
6.  **Finding Driver**: Pulse animation, waiting for match.
7.  **Live Ride**:
    *   Map showing Driver moving to pickup.
    *   Driver details (Car, Plate, Photo).
    *   Call/Chat buttons.
8.  **Payment**: Card entry (Stripe SDK) or Wallet balance.
9.  **Rating**: Stars + Comments.

## Driver App Screens
1.  **Auth & Documents**: Upload license, vehicle photos. Status: "Pending Approval".
2.  **Home (Offline)**: "Go Online" slider.
3.  **Home (Online)**: Map with heatmaps (demand).
4.  **Incoming Request**:
    *   Full screen pop-up / notification.
    *   Countdown timer (15s).
    *   Distance to pickup + Probable fare.
5.  **Navigation**: Turn-by-turn nav (Google Nav SDK or launch external Intent).
6.  **Ride Controls**: "Slide to Arrive", "Slide to Start", "Slide to End".
7.  **Earnings**: Daily breakdown chart.
