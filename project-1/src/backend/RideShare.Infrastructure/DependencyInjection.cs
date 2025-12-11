using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using RideShare.Application.Common.Interfaces;
using RideShare.Infrastructure.Persistence;
using RideShare.Infrastructure.Persistence.Repositories;

namespace RideShare.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructure(this IServiceCollection services, IConfiguration configuration)
    {
        services.AddDbContext<ApplicationDbContext>(options =>
            options.UseNpgsql(
                configuration.GetConnectionString("DefaultConnection"),
                b => b.MigrationsAssembly(typeof(ApplicationDbContext).Assembly.FullName)
                      .UseNetTopologySuite() // Important for PostGIS
            ));

        services.AddScoped<IApplicationDbContext>(provider => provider.GetRequiredService<ApplicationDbContext>());
        
        services.AddScoped(typeof(IRepository<>), typeof(Repository<>));
        services.AddScoped<ITokenService, Services.TokenService>();
        services.AddScoped<IMatchingService, Services.MatchingService>();
        services.AddScoped<IPaymentService, Services.MockPaymentService>();
        
        return services;
    }
}
