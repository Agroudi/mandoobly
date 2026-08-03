// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Listing _$ListingFromJson(Map<String, dynamic> json) => _Listing(
  id: json['id'] as String,
  title: json['title'] as String,
  category: json['category'] as String,
  price: json['price'] as String,
  imageUrl: json['imageUrl'] as String,
  kind: $enumDecode(_$ListingKindEnumMap, json['kind']),
  specs:
      (json['specs'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  rating: (json['rating'] as num?)?.toDouble(),
  badge: json['badge'] as String?,
  location: json['location'] as String?,
  isSaved: json['isSaved'] as bool? ?? false,
  isVerified: json['isVerified'] as bool? ?? false,
);

Map<String, dynamic> _$ListingToJson(_Listing instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'category': instance.category,
  'price': instance.price,
  'imageUrl': instance.imageUrl,
  'kind': _$ListingKindEnumMap[instance.kind]!,
  'specs': instance.specs,
  'rating': instance.rating,
  'badge': instance.badge,
  'location': instance.location,
  'isSaved': instance.isSaved,
  'isVerified': instance.isVerified,
};

const _$ListingKindEnumMap = {
  ListingKind.estate: 'estate',
  ListingKind.auto: 'auto',
  ListingKind.furniture: 'furniture',
  ListingKind.tech: 'tech',
  ListingKind.watches: 'watches',
  ListingKind.collectibles: 'collectibles',
};
