import 'package:freezed_annotation/freezed_annotation.dart';

part 'property.freezed.dart';
part 'property.g.dart';

@freezed
abstract class Property with _$Property {
  const factory Property({
    required String id,
    required String title,
    required String location,
    required String price,
    required String imageUrl,
    required int bedrooms,
    required int bathrooms,
    required int areaSqFt,
    @Default('For Sale') String status,
    @Default(<String>[]) List<String> amenities,
    @Default(<String>[]) List<String> gallery,
    double? rating,
    String? agentName,
    String? agentAvatar,
    String? badge,
    @Default(false) bool isLuxury,
    @Default(false) bool isSaved,
  }) = _Property;

  factory Property.fromJson(Map<String, dynamic> json) =>
      _$PropertyFromJson(json);
}
