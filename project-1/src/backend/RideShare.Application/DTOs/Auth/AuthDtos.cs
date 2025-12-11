namespace RideShare.Application.DTOs.Auth;

public record LoginRequest(string PhoneNumber, string? Code);
public record RegisterRequest(string PhoneNumber, string Name, string? Email, string? ProfileImage);
public record AuthResponse(string Token, string RefreshToken, Guid UserId, string Name);
public record RefreshTokenRequest(string Token, string RefreshToken);
