import 'package:json_annotation/json_annotation.dart';

part 'ride_models.g.dart';

@JsonSerializable()
class CreateRideRequest {
  final double pickupLat;
  final double pickupLng;
  final String pickupAddress;
  final double dropoffLat;
  final double dropoffLng;
  final String dropoffAddress;
  final int rideType; // 0 = Standard, 1 = Premium

  CreateRideRequest({
    required this.pickupLat,
    required this.pickupLng,
    required this.pickupAddress,
    required this.dropoffLat,
    required this.dropoffLng,
    required this.dropoffAddress,
    this.rideType = 0,
  });

  Map<String, dynamic> toJson() => _$CreateRideRequestToJson(this);
}

@JsonSerializable()
class RideDto {
  final String id;
  final String userId;
  final String? driverId;
  final String pickupAddress;
  final String dropoffAddress;
  final double estimatedFare;
  final String status;

  RideDto({
    required this.id,
    required this.userId,
    this.driverId,
    required this.pickupAddress,
    required this.dropoffAddress,
    required this.estimatedFare,
    required this.status,
  });

  factory RideDto.fromJson(Map<String, dynamic> json) => _$RideDtoFromJson(json);
}
