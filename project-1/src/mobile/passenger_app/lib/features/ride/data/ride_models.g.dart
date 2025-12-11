// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateRideRequest _$CreateRideRequestFromJson(Map<String, dynamic> json) =>
    CreateRideRequest(
      pickupLat: (json['pickupLat'] as num).toDouble(),
      pickupLng: (json['pickupLng'] as num).toDouble(),
      pickupAddress: json['pickupAddress'] as String,
      dropoffLat: (json['dropoffLat'] as num).toDouble(),
      dropoffLng: (json['dropoffLng'] as num).toDouble(),
      dropoffAddress: json['dropoffAddress'] as String,
      rideType: (json['rideType'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CreateRideRequestToJson(CreateRideRequest instance) =>
    <String, dynamic>{
      'pickupLat': instance.pickupLat,
      'pickupLng': instance.pickupLng,
      'pickupAddress': instance.pickupAddress,
      'dropoffLat': instance.dropoffLat,
      'dropoffLng': instance.dropoffLng,
      'dropoffAddress': instance.dropoffAddress,
      'rideType': instance.rideType,
    };

RideDto _$RideDtoFromJson(Map<String, dynamic> json) => RideDto(
  id: json['id'] as String,
  userId: json['userId'] as String,
  driverId: json['driverId'] as String?,
  pickupAddress: json['pickupAddress'] as String,
  dropoffAddress: json['dropoffAddress'] as String,
  estimatedFare: (json['estimatedFare'] as num).toDouble(),
  status: json['status'] as String,
);

Map<String, dynamic> _$RideDtoToJson(RideDto instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'driverId': instance.driverId,
  'pickupAddress': instance.pickupAddress,
  'dropoffAddress': instance.dropoffAddress,
  'estimatedFare': instance.estimatedFare,
  'status': instance.status,
};
