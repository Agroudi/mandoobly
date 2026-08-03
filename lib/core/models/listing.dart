import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing.freezed.dart';
part 'listing.g.dart';

enum ListingKind { estate, auto, furniture, tech, watches, collectibles }

@freezed
abstract class Listing with _$Listing {
  const factory Listing({
    required String id,
    required String title,
    required String category,
    required String price,
    required String imageUrl,
    required ListingKind kind,
    @Default(<String, String>{}) Map<String, String> specs,
    double? rating,
    String? badge,
    String? location,
    @Default(false) bool isSaved,
    @Default(false) bool isVerified,
  }) = _Listing;

  factory Listing.fromJson(Map<String, dynamic> json) =>
      _$ListingFromJson(json);
}
