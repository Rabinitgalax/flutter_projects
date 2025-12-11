using RideShare.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using System.Threading;
using System.Threading.Tasks;

namespace RideShare.Application.Common.Interfaces;

public interface IApplicationDbContext
{
    // Expose DbSets for QueryHandlers
    // Or use Repositories. CQRS often uses DbContext directly for Queries, Repositories for Commands.
    // For simplicity here, we'll expose a SaveChangesAsync
    DbSet<User> Users { get; }
    DbSet<Driver> Drivers { get; }
    DbSet<RideRequest> RideRequests { get; }
    // Add others as needed
    Task<int> SaveChangesAsync(CancellationToken cancellationToken);
}

public interface ICurrentUserService
{
    Guid? UserId { get; }
}

public interface IDateTime
{
    DateTime Now { get; }
}
