using MediatR;
using RideShare.Application.Common.Interfaces;
using RideShare.Application.DTOs.Auth;
using RideShare.Domain.Entities;
using System.Threading;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;

namespace RideShare.Application.Features.Auth.Commands;

public record LoginCommand(LoginRequest Request) : IRequest<AuthResponse>;

public class LoginCommandHandler : IRequestHandler<LoginCommand, AuthResponse>
{
    private readonly IApplicationDbContext _context;
    private readonly ITokenService _tokenService;

    public LoginCommandHandler(IApplicationDbContext context, ITokenService tokenService)
    {
        _context = context;
        _tokenService = tokenService;
    }

    public async Task<AuthResponse> Handle(LoginCommand command, CancellationToken cancellationToken)
    {
        var request = command.Request;
        
        // Find user by phone number
        var user = await _context.Users
            .FirstOrDefaultAsync(u => u.PhoneNumber == request.PhoneNumber, cancellationToken);
            
        if (user == null)
        {
            // In a real app, maybe auto-register or return NotFound exception
            // For now, let's assume auto-registration happens in Register endpoint, 
            // so here we might just throw or return null
            throw new Exception("User not found. Please register first.");
        }

        // Verify OTP (Mock logic)
        if (request.Code != "1234") 
        {
             throw new Exception("Invalid OTP");
        }

        var token = _tokenService.GenerateAccessToken(user);
        var refreshToken = _tokenService.GenerateRefreshToken();
        
        // Save refresh token logic would go here (omitted for brevity)

        return new AuthResponse(token, refreshToken, user.Id, user.Name);
    }
}
