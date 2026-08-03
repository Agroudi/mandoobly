import 'package:freezed_annotation/freezed_annotation.dart';

part 'reel.freezed.dart';
part 'reel.g.dart';

@freezed
abstract class Reel with _$Reel {
  const factory Reel({
    required String id,
    required String authorName,
    required String authorAvatar,
    required String caption,
    required String thumbnailUrl,
    required String likes,
    required String comments,
    required String shares,
    String? productTitle,
    String? productPrice,
    String? ctaLabel,
    String? soundtrack,
    @Default(<String>[]) List<String> tags,
    @Default(false) bool isAuthorVerified,
    @Default(false) bool isLiked,
  }) = _Reel;

  factory Reel.fromJson(Map<String, dynamic> json) => _$ReelFromJson(json);
}
