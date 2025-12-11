import 'package:json_annotation/json_annotation.dart';

part 'auth_models.g.dart';

@JsonSerializable()
class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

@JsonSerializable()
class AuthResponse {
  final String token;
  final String refreshToken;
  final String userId;

  AuthResponse({required this.token, required this.refreshToken, required this.userId});

  factory AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);
}

@JsonSerializable()
class OnboardDriverRequest {
  final String userId;
  final String startWorkTime;
  final String endWorkTime;
  final String licenseNumber;
  final String vehicleMake;
  final String vehicleModel;
  final String vehiclePlateNumber;

  OnboardDriverRequest({
    required this.userId,
    required this.startWorkTime,
    required this.endWorkTime,
    required this.licenseNumber,
    required this.vehicleMake,
    required this.vehicleModel,
    required this.vehiclePlateNumber,
  });

  Map<String, dynamic> toJson() => _$OnboardDriverRequestToJson(this);
}
