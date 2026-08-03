// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Reel _$ReelFromJson(Map<String, dynamic> json) => _Reel(
  id: json['id'] as String,
  authorName: json['authorName'] as String,
  authorAvatar: json['authorAvatar'] as String,
  caption: json['caption'] as String,
  thumbnailUrl: json['thumbnailUrl'] as String,
  likes: json['likes'] as String,
  comments: json['comments'] as String,
  shares: json['shares'] as String,
  productTitle: json['productTitle'] as String?,
  productPrice: json['productPrice'] as String?,
  ctaLabel: json['ctaLabel'] as String?,
  soundtrack: json['soundtrack'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  isAuthorVerified: json['isAuthorVerified'] as bool? ?? false,
  isLiked: json['isLiked'] as bool? ?? false,
);

Map<String, dynamic> _$ReelToJson(_Reel instance) => <String, dynamic>{
  'id': instance.id,
  'authorName': instance.authorName,
  'authorAvatar': instance.authorAvatar,
  'caption': instance.caption,
  'thumbnailUrl': instance.thumbnailUrl,
  'likes': instance.likes,
  'comments': instance.comments,
  'shares': instance.shares,
  'productTitle': instance.productTitle,
  'productPrice': instance.productPrice,
  'ctaLabel': instance.ctaLabel,
  'soundtrack': instance.soundtrack,
  'tags': instance.tags,
  'isAuthorVerified': instance.isAuthorVerified,
  'isLiked': instance.isLiked,
};
