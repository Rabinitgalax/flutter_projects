using RideShare.Application.Common.Interfaces;
using RideShare.Domain.Enums;
using NetTopologySuite.Geometries;

namespace RideShare.Infrastructure.Services;

public class PricingService : IPricingService
{
    public decimal CalculateFare(Point pickup, Point dropoff, VehicleType type)
    {
        // Simple Haversine or simple distance calculation for MVP
        // Distance in degrees is rough, assuming 1 degree ~ 111km
        // Better to use a mapping service, but for now, simple math.
        
        var distance = pickup.Distance(dropoff); // This returns degrees in default SRID 4326 geometry, wait, using Geography type in DB but Point in code.
        // NTS Point.Distance is strictly Euclidean unless using ProjNet.
        // Let's assume input points are Lat/Lon.
        
        // Approximate distance in KM (very rough calculation for MVP)
        double distKm = distance * 111.0; 
        
        decimal baseFare = 5.0m;
        decimal ratePerKm = 2.0m;
        
        if (type == VehicleType.Premium) ratePerKm = 5.0m;
        
        return baseFare + (decimal)distKm * ratePerKm;
    }
}
