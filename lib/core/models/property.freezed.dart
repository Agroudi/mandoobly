// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Property {

 String get id; String get title; String get location; String get price; String get imageUrl; int get bedrooms; int get bathrooms; int get areaSqFt; String get status; List<String> get amenities; List<String> get gallery; double? get rating; String? get agentName; String? get agentAvatar; String? get badge; bool get isLuxury; bool get isSaved;
/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyCopyWith<Property> get copyWith => _$PropertyCopyWithImpl<Property>(this as Property, _$identity);

  /// Serializes this Property to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Property&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.location, location) || other.location == location)&&(identical(other.price, price) || other.price == price)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&(identical(other.areaSqFt, areaSqFt) || other.areaSqFt == areaSqFt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.amenities, amenities)&&const DeepCollectionEquality().equals(other.gallery, gallery)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.agentName, agentName) || other.agentName == agentName)&&(identical(other.agentAvatar, agentAvatar) || other.agentAvatar == agentAvatar)&&(identical(other.badge, badge) || other.badge == badge)&&(identical(other.isLuxury, isLuxury) || other.isLuxury == isLuxury)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,location,price,imageUrl,bedrooms,bathrooms,areaSqFt,status,const DeepCollectionEquality().hash(amenities),const DeepCollectionEquality().hash(gallery),rating,agentName,agentAvatar,badge,isLuxury,isSaved);

@override
String toString() {
  return 'Property(id: $id, title: $title, location: $location, price: $price, imageUrl: $imageUrl, bedrooms: $bedrooms, bathrooms: $bathrooms, areaSqFt: $areaSqFt, status: $status, amenities: $amenities, gallery: $gallery, rating: $rating, agentName: $agentName, agentAvatar: $agentAvatar, badge: $badge, isLuxury: $isLuxury, isSaved: $isSaved)';
}


}

/// @nodoc
abstract mixin class $PropertyCopyWith<$Res>  {
  factory $PropertyCopyWith(Property value, $Res Function(Property) _then) = _$PropertyCopyWithImpl;
@useResult
$Res call({
 String id, String title, String location, String price, String imageUrl, int bedrooms, int bathrooms, int areaSqFt, String status, List<String> amenities, List<String> gallery, double? rating, String? agentName, String? agentAvatar, String? badge, bool isLuxury, bool isSaved
});




}
/// @nodoc
class _$PropertyCopyWithImpl<$Res>
    implements $PropertyCopyWith<$Res> {
  _$PropertyCopyWithImpl(this._self, this._then);

  final Property _self;
  final $Res Function(Property) _then;

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? location = null,Object? price = null,Object? imageUrl = null,Object? bedrooms = null,Object? bathrooms = null,Object? areaSqFt = null,Object? status = null,Object? amenities = null,Object? gallery = null,Object? rating = freezed,Object? agentName = freezed,Object? agentAvatar = freezed,Object? badge = freezed,Object? isLuxury = null,Object? isSaved = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,bedrooms: null == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int,bathrooms: null == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int,areaSqFt: null == areaSqFt ? _self.areaSqFt : areaSqFt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,gallery: null == gallery ? _self.gallery : gallery // ignore: cast_nullable_to_non_nullable
as List<String>,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,agentName: freezed == agentName ? _self.agentName : agentName // ignore: cast_nullable_to_non_nullable
as String?,agentAvatar: freezed == agentAvatar ? _self.agentAvatar : agentAvatar // ignore: cast_nullable_to_non_nullable
as String?,badge: freezed == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as String?,isLuxury: null == isLuxury ? _self.isLuxury : isLuxury // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Property].
extension PropertyPatterns on Property {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Property value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Property() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Property value)  $default,){
final _that = this;
switch (_that) {
case _Property():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Property value)?  $default,){
final _that = this;
switch (_that) {
case _Property() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String location,  String price,  String imageUrl,  int bedrooms,  int bathrooms,  int areaSqFt,  String status,  List<String> amenities,  List<String> gallery,  double? rating,  String? agentName,  String? agentAvatar,  String? badge,  bool isLuxury,  bool isSaved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Property() when $default != null:
return $default(_that.id,_that.title,_that.location,_that.price,_that.imageUrl,_that.bedrooms,_that.bathrooms,_that.areaSqFt,_that.status,_that.amenities,_that.gallery,_that.rating,_that.agentName,_that.agentAvatar,_that.badge,_that.isLuxury,_that.isSaved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String location,  String price,  String imageUrl,  int bedrooms,  int bathrooms,  int areaSqFt,  String status,  List<String> amenities,  List<String> gallery,  double? rating,  String? agentName,  String? agentAvatar,  String? badge,  bool isLuxury,  bool isSaved)  $default,) {final _that = this;
switch (_that) {
case _Property():
return $default(_that.id,_that.title,_that.location,_that.price,_that.imageUrl,_that.bedrooms,_that.bathrooms,_that.areaSqFt,_that.status,_that.amenities,_that.gallery,_that.rating,_that.agentName,_that.agentAvatar,_that.badge,_that.isLuxury,_that.isSaved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String location,  String price,  String imageUrl,  int bedrooms,  int bathrooms,  int areaSqFt,  String status,  List<String> amenities,  List<String> gallery,  double? rating,  String? agentName,  String? agentAvatar,  String? badge,  bool isLuxury,  bool isSaved)?  $default,) {final _that = this;
switch (_that) {
case _Property() when $default != null:
return $default(_that.id,_that.title,_that.location,_that.price,_that.imageUrl,_that.bedrooms,_that.bathrooms,_that.areaSqFt,_that.status,_that.amenities,_that.gallery,_that.rating,_that.agentName,_that.agentAvatar,_that.badge,_that.isLuxury,_that.isSaved);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Property implements Property {
  const _Property({required this.id, required this.title, required this.location, required this.price, required this.imageUrl, required this.bedrooms, required this.bathrooms, required this.areaSqFt, this.status = 'For Sale', final  List<String> amenities = const <String>[], final  List<String> gallery = const <String>[], this.rating, this.agentName, this.agentAvatar, this.badge, this.isLuxury = false, this.isSaved = false}): _amenities = amenities,_gallery = gallery;
  factory _Property.fromJson(Map<String, dynamic> json) => _$PropertyFromJson(json);

@override final  String id;
@override final  String title;
@override final  String location;
@override final  String price;
@override final  String imageUrl;
@override final  int bedrooms;
@override final  int bathrooms;
@override final  int areaSqFt;
@override@JsonKey() final  String status;
 final  List<String> _amenities;
@override@JsonKey() List<String> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

 final  List<String> _gallery;
@override@JsonKey() List<String> get gallery {
  if (_gallery is EqualUnmodifiableListView) return _gallery;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gallery);
}

@override final  double? rating;
@override final  String? agentName;
@override final  String? agentAvatar;
@override final  String? badge;
@override@JsonKey() final  bool isLuxury;
@override@JsonKey() final  bool isSaved;

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyCopyWith<_Property> get copyWith => __$PropertyCopyWithImpl<_Property>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Property&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.location, location) || other.location == location)&&(identical(other.price, price) || other.price == price)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&(identical(other.areaSqFt, areaSqFt) || other.areaSqFt == areaSqFt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._amenities, _amenities)&&const DeepCollectionEquality().equals(other._gallery, _gallery)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.agentName, agentName) || other.agentName == agentName)&&(identical(other.agentAvatar, agentAvatar) || other.agentAvatar == agentAvatar)&&(identical(other.badge, badge) || other.badge == badge)&&(identical(other.isLuxury, isLuxury) || other.isLuxury == isLuxury)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,location,price,imageUrl,bedrooms,bathrooms,areaSqFt,status,const DeepCollectionEquality().hash(_amenities),const DeepCollectionEquality().hash(_gallery),rating,agentName,agentAvatar,badge,isLuxury,isSaved);

@override
String toString() {
  return 'Property(id: $id, title: $title, location: $location, price: $price, imageUrl: $imageUrl, bedrooms: $bedrooms, bathrooms: $bathrooms, areaSqFt: $areaSqFt, status: $status, amenities: $amenities, gallery: $gallery, rating: $rating, agentName: $agentName, agentAvatar: $agentAvatar, badge: $badge, isLuxury: $isLuxury, isSaved: $isSaved)';
}


}

/// @nodoc
abstract mixin class _$PropertyCopyWith<$Res> implements $PropertyCopyWith<$Res> {
  factory _$PropertyCopyWith(_Property value, $Res Function(_Property) _then) = __$PropertyCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String location, String price, String imageUrl, int bedrooms, int bathrooms, int areaSqFt, String status, List<String> amenities, List<String> gallery, double? rating, String? agentName, String? agentAvatar, String? badge, bool isLuxury, bool isSaved
});




}
/// @nodoc
class __$PropertyCopyWithImpl<$Res>
    implements _$PropertyCopyWith<$Res> {
  __$PropertyCopyWithImpl(this._self, this._then);

  final _Property _self;
  final $Res Function(_Property) _then;

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? location = null,Object? price = null,Object? imageUrl = null,Object? bedrooms = null,Object? bathrooms = null,Object? areaSqFt = null,Object? status = null,Object? amenities = null,Object? gallery = null,Object? rating = freezed,Object? agentName = freezed,Object? agentAvatar = freezed,Object? badge = freezed,Object? isLuxury = null,Object? isSaved = null,}) {
  return _then(_Property(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,bedrooms: null == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int,bathrooms: null == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int,areaSqFt: null == areaSqFt ? _self.areaSqFt : areaSqFt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,gallery: null == gallery ? _self._gallery : gallery // ignore: cast_nullable_to_non_nullable
as List<String>,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,agentName: freezed == agentName ? _self.agentName : agentName // ignore: cast_nullable_to_non_nullable
as String?,agentAvatar: freezed == agentAvatar ? _self.agentAvatar : agentAvatar // ignore: cast_nullable_to_non_nullable
as String?,badge: freezed == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as String?,isLuxury: null == isLuxury ? _self.isLuxury : isLuxury // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
