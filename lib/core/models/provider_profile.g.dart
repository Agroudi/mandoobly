// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProviderProfile _$ProviderProfileFromJson(
  Map<String, dynamic> json,
) => _ProviderProfile(
  id: json['id'] as String,
  name: json['name'] as String,
  profession: json['profession'] as String,
  avatarUrl: json['avatarUrl'] as String,
  rating: (json['rating'] as num).toDouble(),
  reviewCount: (json['reviewCount'] as num).toInt(),
  hourlyRate: json['hourlyRate'] as String,
  skills:
      (json['skills'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  portfolio:
      (json['portfolio'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  location: json['location'] as String?,
  bio: json['bio'] as String?,
  responseTime: json['responseTime'] as String?,
  jobsCompleted: (json['jobsCompleted'] as num?)?.toInt(),
  isVerified: json['isVerified'] as bool? ?? false,
  isAvailableNow: json['isAvailableNow'] as bool? ?? false,
);

Map<String, dynamic> _$ProviderProfileToJson(_ProviderProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'profession': instance.profession,
      'avatarUrl': instance.avatarUrl,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'hourlyRate': instance.hourlyRate,
      'skills': instance.skills,
      'portfolio': instance.portfolio,
      'location': instance.location,
      'bio': instance.bio,
      'responseTime': instance.responseTime,
      'jobsCompleted': instance.jobsCompleted,
      'isVerified': instance.isVerified,
      'isAvailableNow': instance.isAvailableNow,
    };
