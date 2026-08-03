// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Reel {

 String get id; String get authorName; String get authorAvatar; String get caption; String get thumbnailUrl; String get likes; String get comments; String get shares; String? get productTitle; String? get productPrice; String? get ctaLabel; String? get soundtrack; List<String> get tags; bool get isAuthorVerified; bool get isLiked;
/// Create a copy of Reel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReelCopyWith<Reel> get copyWith => _$ReelCopyWithImpl<Reel>(this as Reel, _$identity);

  /// Serializes this Reel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Reel&&(identical(other.id, id) || other.id == id)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.authorAvatar, authorAvatar) || other.authorAvatar == authorAvatar)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.comments, comments) || other.comments == comments)&&(identical(other.shares, shares) || other.shares == shares)&&(identical(other.productTitle, productTitle) || other.productTitle == productTitle)&&(identical(other.productPrice, productPrice) || other.productPrice == productPrice)&&(identical(other.ctaLabel, ctaLabel) || other.ctaLabel == ctaLabel)&&(identical(other.soundtrack, soundtrack) || other.soundtrack == soundtrack)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.isAuthorVerified, isAuthorVerified) || other.isAuthorVerified == isAuthorVerified)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,authorName,authorAvatar,caption,thumbnailUrl,likes,comments,shares,productTitle,productPrice,ctaLabel,soundtrack,const DeepCollectionEquality().hash(tags),isAuthorVerified,isLiked);

@override
String toString() {
  return 'Reel(id: $id, authorName: $authorName, authorAvatar: $authorAvatar, caption: $caption, thumbnailUrl: $thumbnailUrl, likes: $likes, comments: $comments, shares: $shares, productTitle: $productTitle, productPrice: $productPrice, ctaLabel: $ctaLabel, soundtrack: $soundtrack, tags: $tags, isAuthorVerified: $isAuthorVerified, isLiked: $isLiked)';
}


}

/// @nodoc
abstract mixin class $ReelCopyWith<$Res>  {
  factory $ReelCopyWith(Reel value, $Res Function(Reel) _then) = _$ReelCopyWithImpl;
@useResult
$Res call({
 String id, String authorName, String authorAvatar, String caption, String thumbnailUrl, String likes, String comments, String shares, String? productTitle, String? productPrice, String? ctaLabel, String? soundtrack, List<String> tags, bool isAuthorVerified, bool isLiked
});




}
/// @nodoc
class _$ReelCopyWithImpl<$Res>
    implements $ReelCopyWith<$Res> {
  _$ReelCopyWithImpl(this._self, this._then);

  final Reel _self;
  final $Res Function(Reel) _then;

/// Create a copy of Reel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? authorName = null,Object? authorAvatar = null,Object? caption = null,Object? thumbnailUrl = null,Object? likes = null,Object? comments = null,Object? shares = null,Object? productTitle = freezed,Object? productPrice = freezed,Object? ctaLabel = freezed,Object? soundtrack = freezed,Object? tags = null,Object? isAuthorVerified = null,Object? isLiked = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,authorAvatar: null == authorAvatar ? _self.authorAvatar : authorAvatar // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as String,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as String,shares: null == shares ? _self.shares : shares // ignore: cast_nullable_to_non_nullable
as String,productTitle: freezed == productTitle ? _self.productTitle : productTitle // ignore: cast_nullable_to_non_nullable
as String?,productPrice: freezed == productPrice ? _self.productPrice : productPrice // ignore: cast_nullable_to_non_nullable
as String?,ctaLabel: freezed == ctaLabel ? _self.ctaLabel : ctaLabel // ignore: cast_nullable_to_non_nullable
as String?,soundtrack: freezed == soundtrack ? _self.soundtrack : soundtrack // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,isAuthorVerified: null == isAuthorVerified ? _self.isAuthorVerified : isAuthorVerified // ignore: cast_nullable_to_non_nullable
as bool,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Reel].
extension ReelPatterns on Reel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Reel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Reel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Reel value)  $default,){
final _that = this;
switch (_that) {
case _Reel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Reel value)?  $default,){
final _that = this;
switch (_that) {
case _Reel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String authorName,  String authorAvatar,  String caption,  String thumbnailUrl,  String likes,  String comments,  String shares,  String? productTitle,  String? productPrice,  String? ctaLabel,  String? soundtrack,  List<String> tags,  bool isAuthorVerified,  bool isLiked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Reel() when $default != null:
return $default(_that.id,_that.authorName,_that.authorAvatar,_that.caption,_that.thumbnailUrl,_that.likes,_that.comments,_that.shares,_that.productTitle,_that.productPrice,_that.ctaLabel,_that.soundtrack,_that.tags,_that.isAuthorVerified,_that.isLiked);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String authorName,  String authorAvatar,  String caption,  String thumbnailUrl,  String likes,  String comments,  String shares,  String? productTitle,  String? productPrice,  String? ctaLabel,  String? soundtrack,  List<String> tags,  bool isAuthorVerified,  bool isLiked)  $default,) {final _that = this;
switch (_that) {
case _Reel():
return $default(_that.id,_that.authorName,_that.authorAvatar,_that.caption,_that.thumbnailUrl,_that.likes,_that.comments,_that.shares,_that.productTitle,_that.productPrice,_that.ctaLabel,_that.soundtrack,_that.tags,_that.isAuthorVerified,_that.isLiked);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String authorName,  String authorAvatar,  String caption,  String thumbnailUrl,  String likes,  String comments,  String shares,  String? productTitle,  String? productPrice,  String? ctaLabel,  String? soundtrack,  List<String> tags,  bool isAuthorVerified,  bool isLiked)?  $default,) {final _that = this;
switch (_that) {
case _Reel() when $default != null:
return $default(_that.id,_that.authorName,_that.authorAvatar,_that.caption,_that.thumbnailUrl,_that.likes,_that.comments,_that.shares,_that.productTitle,_that.productPrice,_that.ctaLabel,_that.soundtrack,_that.tags,_that.isAuthorVerified,_that.isLiked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Reel implements Reel {
  const _Reel({required this.id, required this.authorName, required this.authorAvatar, required this.caption, required this.thumbnailUrl, required this.likes, required this.comments, required this.shares, this.productTitle, this.productPrice, this.ctaLabel, this.soundtrack, final  List<String> tags = const <String>[], this.isAuthorVerified = false, this.isLiked = false}): _tags = tags;
  factory _Reel.fromJson(Map<String, dynamic> json) => _$ReelFromJson(json);

@override final  String id;
@override final  String authorName;
@override final  String authorAvatar;
@override final  String caption;
@override final  String thumbnailUrl;
@override final  String likes;
@override final  String comments;
@override final  String shares;
@override final  String? productTitle;
@override final  String? productPrice;
@override final  String? ctaLabel;
@override final  String? soundtrack;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool isAuthorVerified;
@override@JsonKey() final  bool isLiked;

/// Create a copy of Reel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReelCopyWith<_Reel> get copyWith => __$ReelCopyWithImpl<_Reel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reel&&(identical(other.id, id) || other.id == id)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.authorAvatar, authorAvatar) || other.authorAvatar == authorAvatar)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.comments, comments) || other.comments == comments)&&(identical(other.shares, shares) || other.shares == shares)&&(identical(other.productTitle, productTitle) || other.productTitle == productTitle)&&(identical(other.productPrice, productPrice) || other.productPrice == productPrice)&&(identical(other.ctaLabel, ctaLabel) || other.ctaLabel == ctaLabel)&&(identical(other.soundtrack, soundtrack) || other.soundtrack == soundtrack)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.isAuthorVerified, isAuthorVerified) || other.isAuthorVerified == isAuthorVerified)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,authorName,authorAvatar,caption,thumbnailUrl,likes,comments,shares,productTitle,productPrice,ctaLabel,soundtrack,const DeepCollectionEquality().hash(_tags),isAuthorVerified,isLiked);

@override
String toString() {
  return 'Reel(id: $id, authorName: $authorName, authorAvatar: $authorAvatar, caption: $caption, thumbnailUrl: $thumbnailUrl, likes: $likes, comments: $comments, shares: $shares, productTitle: $productTitle, productPrice: $productPrice, ctaLabel: $ctaLabel, soundtrack: $soundtrack, tags: $tags, isAuthorVerified: $isAuthorVerified, isLiked: $isLiked)';
}


}

/// @nodoc
abstract mixin class _$ReelCopyWith<$Res> implements $ReelCopyWith<$Res> {
  factory _$ReelCopyWith(_Reel value, $Res Function(_Reel) _then) = __$ReelCopyWithImpl;
@override @useResult
$Res call({
 String id, String authorName, String authorAvatar, String caption, String thumbnailUrl, String likes, String comments, String shares, String? productTitle, String? productPrice, String? ctaLabel, String? soundtrack, List<String> tags, bool isAuthorVerified, bool isLiked
});




}
/// @nodoc
class __$ReelCopyWithImpl<$Res>
    implements _$ReelCopyWith<$Res> {
  __$ReelCopyWithImpl(this._self, this._then);

  final _Reel _self;
  final $Res Function(_Reel) _then;

/// Create a copy of Reel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? authorName = null,Object? authorAvatar = null,Object? caption = null,Object? thumbnailUrl = null,Object? likes = null,Object? comments = null,Object? shares = null,Object? productTitle = freezed,Object? productPrice = freezed,Object? ctaLabel = freezed,Object? soundtrack = freezed,Object? tags = null,Object? isAuthorVerified = null,Object? isLiked = null,}) {
  return _then(_Reel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,authorAvatar: null == authorAvatar ? _self.authorAvatar : authorAvatar // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as String,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as String,shares: null == shares ? _self.shares : shares // ignore: cast_nullable_to_non_nullable
as String,productTitle: freezed == productTitle ? _self.productTitle : productTitle // ignore: cast_nullable_to_non_nullable
as String?,productPrice: freezed == productPrice ? _self.productPrice : productPrice // ignore: cast_nullable_to_non_nullable
as String?,ctaLabel: freezed == ctaLabel ? _self.ctaLabel : ctaLabel // ignore: cast_nullable_to_non_nullable
as String?,soundtrack: freezed == soundtrack ? _self.soundtrack : soundtrack // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,isAuthorVerified: null == isAuthorVerified ? _self.isAuthorVerified : isAuthorVerified // ignore: cast_nullable_to_non_nullable
as bool,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
