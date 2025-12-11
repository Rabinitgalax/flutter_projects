// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
  email: json['email'] as String,
  password: json['password'] as String,
);

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{'email': instance.email, 'password': instance.password};

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
  token: json['token'] as String,
  refreshToken: json['refreshToken'] as String,
  userId: json['userId'] as String,
);

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'token': instance.token,
      'refreshToken': instance.refreshToken,
      'userId': instance.userId,
    };

OnboardDriverRequest _$OnboardDriverRequestFromJson(
  Map<String, dynamic> json,
) => OnboardDriverRequest(
  userId: json['userId'] as String,
  startWorkTime: json['startWorkTime'] as String,
  endWorkTime: json['endWorkTime'] as String,
  licenseNumber: json['licenseNumber'] as String,
  vehicleMake: json['vehicleMake'] as String,
  vehicleModel: json['vehicleModel'] as String,
  vehiclePlateNumber: json['vehiclePlateNumber'] as String,
);

Map<String, dynamic> _$OnboardDriverRequestToJson(
  OnboardDriverRequest instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'startWorkTime': instance.startWorkTime,
  'endWorkTime': instance.endWorkTime,
  'licenseNumber': instance.licenseNumber,
  'vehicleMake': instance.vehicleMake,
  'vehicleModel': instance.vehicleModel,
  'vehiclePlateNumber': instance.vehiclePlateNumber,
};
