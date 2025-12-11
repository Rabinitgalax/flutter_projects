using MediatR;
using RideShare.Application.Common.Interfaces;
using RideShare.Application.DTOs.Auth;
using RideShare.Domain.Entities;
using System.Threading;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;

namespace RideShare.Application.Features.Auth.Commands;

public record RegisterCommand(RegisterRequest Request) : IRequest<AuthResponse>;

public class RegisterCommandHandler : IRequestHandler<RegisterCommand, AuthResponse>
{
    private readonly IApplicationDbContext _context;
    private readonly ITokenService _tokenService;
    private readonly IRepository<Wallet> _walletRepository;

    public RegisterCommandHandler(IApplicationDbContext context, ITokenService tokenService, IRepository<Wallet> walletRepository)
    {
        _context = context;
        _tokenService = tokenService;
        _walletRepository = walletRepository;
    }

    public async Task<AuthResponse> Handle(RegisterCommand command, CancellationToken cancellationToken)
    {
        var request = command.Request;

        var existingUser = await _context.Users
            .AnyAsync(u => u.PhoneNumber == request.PhoneNumber, cancellationToken);

        if (existingUser)
        {
            throw new Exception("User already exists.");
        }

        var newUser = new User
        {
            PhoneNumber = request.PhoneNumber,
            Name = request.Name,
            Email = request.Email,
            ProfileImageUrl = request.ProfileImage
        };

        _context.Users.Add(newUser);
        await _context.SaveChangesAsync(cancellationToken);
        
        // Create Wallet for new user
        var wallet = new Wallet { UserId = newUser.Id, Balance = 0, Currency = "USD" };
        await _walletRepository.AddAsync(wallet);

        var token = _tokenService.GenerateAccessToken(newUser);
        var refreshToken = _tokenService.GenerateRefreshToken();

        return new AuthResponse(token, refreshToken, newUser.Id, newUser.Name);
    }
}
