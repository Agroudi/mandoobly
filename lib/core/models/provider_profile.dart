import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_profile.freezed.dart';
part 'provider_profile.g.dart';

@freezed
abstract class ProviderProfile with _$ProviderProfile {
  const factory ProviderProfile({
    required String id,
    required String name,
    required String profession,
    required String avatarUrl,
    required double rating,
    required int reviewCount,
    required String hourlyRate,
    @Default(<String>[]) List<String> skills,
    @Default(<String>[]) List<String> portfolio,
    String? location,
    String? bio,
    String? responseTime,
    int? jobsCompleted,
    @Default(false) bool isVerified,
    @Default(false) bool isAvailableNow,
  }) = _ProviderProfile;

  factory ProviderProfile.fromJson(Map<String, dynamic> json) =>
      _$ProviderProfileFromJson(json);
}
