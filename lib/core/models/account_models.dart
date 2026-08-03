import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_models.freezed.dart';
part 'account_models.g.dart';

enum OrderStatus { pending, confirmed, inProgress, completed, cancelled }

enum TransactionKind { payment, payout, refund, topUp }

@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required String fullName,
    required String email,
    required String avatarUrl,
    required String location,
    String? phone,
    String? bio,
    String? memberSince,
    @Default(0) int listingCount,
    @Default(0) int savedCount,
    @Default(0) int reviewCount,
    @Default(0.0) double rating,
    @Default(false) bool isProvider,
    @Default(false) bool isVerified,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}

@freezed
abstract class OrderSummary with _$OrderSummary {
  const factory OrderSummary({
    required String id,
    required String reference,
    required String title,
    required String subtitle,
    required String amount,
    required String date,
    required String imageUrl,
    required OrderStatus status,
    @Default(<String>[]) List<String> timeline,
  }) = _OrderSummary;

  factory OrderSummary.fromJson(Map<String, dynamic> json) =>
      _$OrderSummaryFromJson(json);
}

@freezed
abstract class BookingSummary with _$BookingSummary {
  const factory BookingSummary({
    required String id,
    required String serviceName,
    required String providerName,
    required String providerAvatar,
    required String scheduledFor,
    required String amount,
    required OrderStatus status,
    String? address,
    String? duration,
  }) = _BookingSummary;

  factory BookingSummary.fromJson(Map<String, dynamic> json) =>
      _$BookingSummaryFromJson(json);
}

@freezed
abstract class WalletTransaction with _$WalletTransaction {
  const factory WalletTransaction({
    required String id,
    required String title,
    required String subtitle,
    required String amount,
    required String date,
    required TransactionKind kind,
    @Default(true) bool isSettled,
  }) = _WalletTransaction;

  factory WalletTransaction.fromJson(Map<String, dynamic> json) =>
      _$WalletTransactionFromJson(json);
}

@freezed
abstract class PaymentMethod with _$PaymentMethod {
  const factory PaymentMethod({
    required String id,
    required String label,
    required String detail,
    required String brand,
    @Default(false) bool isDefault,
  }) = _PaymentMethod;

  factory PaymentMethod.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodFromJson(json);
}

@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String title,
    required String body,
    required String time,
    required String category,
    @Default(false) bool isUnread,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}
