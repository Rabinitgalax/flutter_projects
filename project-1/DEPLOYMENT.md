# Deployment & Security Guide

## 1. Local Deployment (Docker Compose)
To run the entire stack (Backend, Admin Panel, Database, Redis) locally:
1.  Ensure Docker Desktop is running.
2.  Navigate to the project root: `cd d:/my_personal/flutter/project-1`
3.  Run: `docker-compose up --build -d`
4.  Access Services:
    *   **Admin Panel**: http://localhost:3000
    *   **API**: http://localhost:5000/swagger
    *   **DB**: localhost:5432 (User: admin, Pwd: password)

## 2. Cloud Deployment (Azure/AWS)
### Backend
- Build the Docker image: `docker build -t rideshare-api -f src/backend/RideShare.WebApi/Dockerfile .`
- Push to Container Registry (ACR/ECR).
- Deploy to **Azure App Service for Containers** or **AWS ECS**.
- Set Environment Variables:
    *   `ConnectionStrings__DefaultConnection`: Production DB String.
    *   `ConnectionStrings__Redis`: Production Redis String.
    *   `JwtSettings__Secret`: A strong, random secret key.

### Frontend (Admin Panel)
- Build the Nginx image.
- Deploy to **Azure Web App** or **AWS S3 + CloudFront**.

### Mobile Apps
- **Android**:
    - Build App Bundle: `flutter build appbundle`
    - Upload to Google Play Console.
- **iOS**:
    - Build IPA: `flutter build ipa`
    - Upload via Transporter to App Store Connect.
- **API Keys**: ensure `google_maps_api_key` is restricted to your production bundle IDs.

## 3. Security Best Practices
1.  **Secrets Management**: Never commit `appsettings.json` with real keys. Use Azure KeyVault or AWS Secrets Manager.
2.  **HTTPS**: Enforce HTTPS on all APIs and Web Panels. Configure Nginx or the Load Balancer to handle SSL termination.
3.  **Database**:
    - Use Managed Databases (Azure SQL / RDS) in production.
    - Restrict IP access to the database.
4.  **Auth**:
    - The current JWT implementation is basic. For enterprise use, consider IdentityServer4 or Auth0.
    - Rotate JWT signing keys regularly.
