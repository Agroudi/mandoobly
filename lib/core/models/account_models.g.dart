// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  id: json['id'] as String,
  fullName: json['fullName'] as String,
  email: json['email'] as String,
  avatarUrl: json['avatarUrl'] as String,
  location: json['location'] as String,
  phone: json['phone'] as String?,
  bio: json['bio'] as String?,
  memberSince: json['memberSince'] as String?,
  listingCount: (json['listingCount'] as num?)?.toInt() ?? 0,
  savedCount: (json['savedCount'] as num?)?.toInt() ?? 0,
  reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
  rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
  isProvider: json['isProvider'] as bool? ?? false,
  isVerified: json['isVerified'] as bool? ?? false,
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'email': instance.email,
      'avatarUrl': instance.avatarUrl,
      'location': instance.location,
      'phone': instance.phone,
      'bio': instance.bio,
      'memberSince': instance.memberSince,
      'listingCount': instance.listingCount,
      'savedCount': instance.savedCount,
      'reviewCount': instance.reviewCount,
      'rating': instance.rating,
      'isProvider': instance.isProvider,
      'isVerified': instance.isVerified,
    };

_OrderSummary _$OrderSummaryFromJson(Map<String, dynamic> json) =>
    _OrderSummary(
      id: json['id'] as String,
      reference: json['reference'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      amount: json['amount'] as String,
      date: json['date'] as String,
      imageUrl: json['imageUrl'] as String,
      status: $enumDecode(_$OrderStatusEnumMap, json['status']),
      timeline:
          (json['timeline'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$OrderSummaryToJson(_OrderSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'amount': instance.amount,
      'date': instance.date,
      'imageUrl': instance.imageUrl,
      'status': _$OrderStatusEnumMap[instance.status]!,
      'timeline': instance.timeline,
    };

const _$OrderStatusEnumMap = {
  OrderStatus.pending: 'pending',
  OrderStatus.confirmed: 'confirmed',
  OrderStatus.inProgress: 'inProgress',
  OrderStatus.completed: 'completed',
  OrderStatus.cancelled: 'cancelled',
};

_BookingSummary _$BookingSummaryFromJson(Map<String, dynamic> json) =>
    _BookingSummary(
      id: json['id'] as String,
      serviceName: json['serviceName'] as String,
      providerName: json['providerName'] as String,
      providerAvatar: json['providerAvatar'] as String,
      scheduledFor: json['scheduledFor'] as String,
      amount: json['amount'] as String,
      status: $enumDecode(_$OrderStatusEnumMap, json['status']),
      address: json['address'] as String?,
      duration: json['duration'] as String?,
    );

Map<String, dynamic> _$BookingSummaryToJson(_BookingSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'serviceName': instance.serviceName,
      'providerName': instance.providerName,
      'providerAvatar': instance.providerAvatar,
      'scheduledFor': instance.scheduledFor,
      'amount': instance.amount,
      'status': _$OrderStatusEnumMap[instance.status]!,
      'address': instance.address,
      'duration': instance.duration,
    };

_WalletTransaction _$WalletTransactionFromJson(Map<String, dynamic> json) =>
    _WalletTransaction(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      amount: json['amount'] as String,
      date: json['date'] as String,
      kind: $enumDecode(_$TransactionKindEnumMap, json['kind']),
      isSettled: json['isSettled'] as bool? ?? true,
    );

Map<String, dynamic> _$WalletTransactionToJson(_WalletTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'amount': instance.amount,
      'date': instance.date,
      'kind': _$TransactionKindEnumMap[instance.kind]!,
      'isSettled': instance.isSettled,
    };

const _$TransactionKindEnumMap = {
  TransactionKind.payment: 'payment',
  TransactionKind.payout: 'payout',
  TransactionKind.refund: 'refund',
  TransactionKind.topUp: 'topUp',
};

_PaymentMethod _$PaymentMethodFromJson(Map<String, dynamic> json) =>
    _PaymentMethod(
      id: json['id'] as String,
      label: json['label'] as String,
      detail: json['detail'] as String,
      brand: json['brand'] as String,
      isDefault: json['isDefault'] as bool? ?? false,
    );

Map<String, dynamic> _$PaymentMethodToJson(_PaymentMethod instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'detail': instance.detail,
      'brand': instance.brand,
      'isDefault': instance.isDefault,
    };

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      time: json['time'] as String,
      category: json['category'] as String,
      isUnread: json['isUnread'] as bool? ?? false,
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'time': instance.time,
      'category': instance.category,
      'isUnread': instance.isUnread,
    };
