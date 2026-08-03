// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Property _$PropertyFromJson(Map<String, dynamic> json) => _Property(
  id: json['id'] as String,
  title: json['title'] as String,
  location: json['location'] as String,
  price: json['price'] as String,
  imageUrl: json['imageUrl'] as String,
  bedrooms: (json['bedrooms'] as num).toInt(),
  bathrooms: (json['bathrooms'] as num).toInt(),
  areaSqFt: (json['areaSqFt'] as num).toInt(),
  status: json['status'] as String? ?? 'For Sale',
  amenities:
      (json['amenities'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  gallery:
      (json['gallery'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  rating: (json['rating'] as num?)?.toDouble(),
  agentName: json['agentName'] as String?,
  agentAvatar: json['agentAvatar'] as String?,
  badge: json['badge'] as String?,
  isLuxury: json['isLuxury'] as bool? ?? false,
  isSaved: json['isSaved'] as bool? ?? false,
);

Map<String, dynamic> _$PropertyToJson(_Property instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'location': instance.location,
  'price': instance.price,
  'imageUrl': instance.imageUrl,
  'bedrooms': instance.bedrooms,
  'bathrooms': instance.bathrooms,
  'areaSqFt': instance.areaSqFt,
  'status': instance.status,
  'amenities': instance.amenities,
  'gallery': instance.gallery,
  'rating': instance.rating,
  'agentName': instance.agentName,
  'agentAvatar': instance.agentAvatar,
  'badge': instance.badge,
  'isLuxury': instance.isLuxury,
  'isSaved': instance.isSaved,
};
