using RideShare.Domain.Enums;
using NetTopologySuite.Geometries;

namespace RideShare.Application.Common.Interfaces;

public interface IPricingService
{
    decimal CalculateFare(Point pickup, Point dropoff, VehicleType type);
}
