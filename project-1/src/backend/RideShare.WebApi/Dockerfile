# Build Stage
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy solution and project files
COPY ["src/backend/RideShare.WebApi/RideShare.WebApi.csproj", "src/backend/RideShare.WebApi/"]
COPY ["src/backend/RideShare.Application/RideShare.Application.csproj", "src/backend/RideShare.Application/"]
COPY ["src/backend/RideShare.Domain/RideShare.Domain.csproj", "src/backend/RideShare.Domain/"]
COPY ["src/backend/RideShare.Infrastructure/RideShare.Infrastructure.csproj", "src/backend/RideShare.Infrastructure/"]

# Restore dependencies
RUN dotnet restore "src/backend/RideShare.WebApi/RideShare.WebApi.csproj"

# Copy everything else and build
COPY src/backend/ src/backend/
WORKDIR "/src/src/backend/RideShare.WebApi"
RUN dotnet build "RideShare.WebApi.csproj" -c Release -o /app/build

# Publish Stage
FROM build AS publish
RUN dotnet publish "RideShare.WebApi.csproj" -c Release -o /app/publish

# Final Stage
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
EXPOSE 80
EXPOSE 443
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "RideShare.WebApi.dll"]
