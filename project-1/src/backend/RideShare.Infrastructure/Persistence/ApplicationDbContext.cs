using Microsoft.EntityFrameworkCore;
using RideShare.Domain.Entities;
using RideShare.Application.Common.Interfaces;
using System.Reflection;

namespace RideShare.Infrastructure.Persistence;

public class ApplicationDbContext : DbContext, IApplicationDbContext
{
    public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options) : base(options)
    {
    }

    public DbSet<User> Users { get; set; }
    public DbSet<Driver> Drivers { get; set; }
    public DbSet<Vehicle> Vehicles { get; set; }
    public DbSet<DriverDocument> DriverDocuments { get; set; }
    public DbSet<RideRequest> RideRequests { get; set; }
    public DbSet<RideAssignment> RideAssignments { get; set; }
    public DbSet<RideTracking> RideTracking { get; set; }
    public DbSet<Wallet> Wallets { get; set; }
    public DbSet<Transaction> Transactions { get; set; }
    public DbSet<DriverPayout> DriverPayouts { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);
        
        // Apply configurations from this assembly
        modelBuilder.ApplyConfigurationsFromAssembly(Assembly.GetExecutingAssembly());
        
        // PostGIS extension
        modelBuilder.HasPostgresExtension("postgis");
    }
}
