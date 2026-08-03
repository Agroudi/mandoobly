// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'provider_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProviderProfile {

 String get id; String get name; String get profession; String get avatarUrl; double get rating; int get reviewCount; String get hourlyRate; List<String> get skills; List<String> get portfolio; String? get location; String? get bio; String? get responseTime; int? get jobsCompleted; bool get isVerified; bool get isAvailableNow;
/// Create a copy of ProviderProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProviderProfileCopyWith<ProviderProfile> get copyWith => _$ProviderProfileCopyWithImpl<ProviderProfile>(this as ProviderProfile, _$identity);

  /// Serializes this ProviderProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProviderProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&(identical(other.hourlyRate, hourlyRate) || other.hourlyRate == hourlyRate)&&const DeepCollectionEquality().equals(other.skills, skills)&&const DeepCollectionEquality().equals(other.portfolio, portfolio)&&(identical(other.location, location) || other.location == location)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.responseTime, responseTime) || other.responseTime == responseTime)&&(identical(other.jobsCompleted, jobsCompleted) || other.jobsCompleted == jobsCompleted)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.isAvailableNow, isAvailableNow) || other.isAvailableNow == isAvailableNow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,profession,avatarUrl,rating,reviewCount,hourlyRate,const DeepCollectionEquality().hash(skills),const DeepCollectionEquality().hash(portfolio),location,bio,responseTime,jobsCompleted,isVerified,isAvailableNow);

@override
String toString() {
  return 'ProviderProfile(id: $id, name: $name, profession: $profession, avatarUrl: $avatarUrl, rating: $rating, reviewCount: $reviewCount, hourlyRate: $hourlyRate, skills: $skills, portfolio: $portfolio, location: $location, bio: $bio, responseTime: $responseTime, jobsCompleted: $jobsCompleted, isVerified: $isVerified, isAvailableNow: $isAvailableNow)';
}


}

/// @nodoc
abstract mixin class $ProviderProfileCopyWith<$Res>  {
  factory $ProviderProfileCopyWith(ProviderProfile value, $Res Function(ProviderProfile) _then) = _$ProviderProfileCopyWithImpl;
@useResult
$Res call({
 String id, String name, String profession, String avatarUrl, double rating, int reviewCount, String hourlyRate, List<String> skills, List<String> portfolio, String? location, String? bio, String? responseTime, int? jobsCompleted, bool isVerified, bool isAvailableNow
});




}
/// @nodoc
class _$ProviderProfileCopyWithImpl<$Res>
    implements $ProviderProfileCopyWith<$Res> {
  _$ProviderProfileCopyWithImpl(this._self, this._then);

  final ProviderProfile _self;
  final $Res Function(ProviderProfile) _then;

/// Create a copy of ProviderProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? profession = null,Object? avatarUrl = null,Object? rating = null,Object? reviewCount = null,Object? hourlyRate = null,Object? skills = null,Object? portfolio = null,Object? location = freezed,Object? bio = freezed,Object? responseTime = freezed,Object? jobsCompleted = freezed,Object? isVerified = null,Object? isAvailableNow = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profession: null == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,hourlyRate: null == hourlyRate ? _self.hourlyRate : hourlyRate // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,portfolio: null == portfolio ? _self.portfolio : portfolio // ignore: cast_nullable_to_non_nullable
as List<String>,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,responseTime: freezed == responseTime ? _self.responseTime : responseTime // ignore: cast_nullable_to_non_nullable
as String?,jobsCompleted: freezed == jobsCompleted ? _self.jobsCompleted : jobsCompleted // ignore: cast_nullable_to_non_nullable
as int?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,isAvailableNow: null == isAvailableNow ? _self.isAvailableNow : isAvailableNow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProviderProfile].
extension ProviderProfilePatterns on ProviderProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProviderProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProviderProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProviderProfile value)  $default,){
final _that = this;
switch (_that) {
case _ProviderProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProviderProfile value)?  $default,){
final _that = this;
switch (_that) {
case _ProviderProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String profession,  String avatarUrl,  double rating,  int reviewCount,  String hourlyRate,  List<String> skills,  List<String> portfolio,  String? location,  String? bio,  String? responseTime,  int? jobsCompleted,  bool isVerified,  bool isAvailableNow)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProviderProfile() when $default != null:
return $default(_that.id,_that.name,_that.profession,_that.avatarUrl,_that.rating,_that.reviewCount,_that.hourlyRate,_that.skills,_that.portfolio,_that.location,_that.bio,_that.responseTime,_that.jobsCompleted,_that.isVerified,_that.isAvailableNow);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String profession,  String avatarUrl,  double rating,  int reviewCount,  String hourlyRate,  List<String> skills,  List<String> portfolio,  String? location,  String? bio,  String? responseTime,  int? jobsCompleted,  bool isVerified,  bool isAvailableNow)  $default,) {final _that = this;
switch (_that) {
case _ProviderProfile():
return $default(_that.id,_that.name,_that.profession,_that.avatarUrl,_that.rating,_that.reviewCount,_that.hourlyRate,_that.skills,_that.portfolio,_that.location,_that.bio,_that.responseTime,_that.jobsCompleted,_that.isVerified,_that.isAvailableNow);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String profession,  String avatarUrl,  double rating,  int reviewCount,  String hourlyRate,  List<String> skills,  List<String> portfolio,  String? location,  String? bio,  String? responseTime,  int? jobsCompleted,  bool isVerified,  bool isAvailableNow)?  $default,) {final _that = this;
switch (_that) {
case _ProviderProfile() when $default != null:
return $default(_that.id,_that.name,_that.profession,_that.avatarUrl,_that.rating,_that.reviewCount,_that.hourlyRate,_that.skills,_that.portfolio,_that.location,_that.bio,_that.responseTime,_that.jobsCompleted,_that.isVerified,_that.isAvailableNow);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProviderProfile implements ProviderProfile {
  const _ProviderProfile({required this.id, required this.name, required this.profession, required this.avatarUrl, required this.rating, required this.reviewCount, required this.hourlyRate, final  List<String> skills = const <String>[], final  List<String> portfolio = const <String>[], this.location, this.bio, this.responseTime, this.jobsCompleted, this.isVerified = false, this.isAvailableNow = false}): _skills = skills,_portfolio = portfolio;
  factory _ProviderProfile.fromJson(Map<String, dynamic> json) => _$ProviderProfileFromJson(json);

@override final  String id;
@override final  String name;
@override final  String profession;
@override final  String avatarUrl;
@override final  double rating;
@override final  int reviewCount;
@override final  String hourlyRate;
 final  List<String> _skills;
@override@JsonKey() List<String> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

 final  List<String> _portfolio;
@override@JsonKey() List<String> get portfolio {
  if (_portfolio is EqualUnmodifiableListView) return _portfolio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_portfolio);
}

@override final  String? location;
@override final  String? bio;
@override final  String? responseTime;
@override final  int? jobsCompleted;
@override@JsonKey() final  bool isVerified;
@override@JsonKey() final  bool isAvailableNow;

/// Create a copy of ProviderProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProviderProfileCopyWith<_ProviderProfile> get copyWith => __$ProviderProfileCopyWithImpl<_ProviderProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProviderProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProviderProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&(identical(other.hourlyRate, hourlyRate) || other.hourlyRate == hourlyRate)&&const DeepCollectionEquality().equals(other._skills, _skills)&&const DeepCollectionEquality().equals(other._portfolio, _portfolio)&&(identical(other.location, location) || other.location == location)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.responseTime, responseTime) || other.responseTime == responseTime)&&(identical(other.jobsCompleted, jobsCompleted) || other.jobsCompleted == jobsCompleted)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.isAvailableNow, isAvailableNow) || other.isAvailableNow == isAvailableNow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,profession,avatarUrl,rating,reviewCount,hourlyRate,const DeepCollectionEquality().hash(_skills),const DeepCollectionEquality().hash(_portfolio),location,bio,responseTime,jobsCompleted,isVerified,isAvailableNow);

@override
String toString() {
  return 'ProviderProfile(id: $id, name: $name, profession: $profession, avatarUrl: $avatarUrl, rating: $rating, reviewCount: $reviewCount, hourlyRate: $hourlyRate, skills: $skills, portfolio: $portfolio, location: $location, bio: $bio, responseTime: $responseTime, jobsCompleted: $jobsCompleted, isVerified: $isVerified, isAvailableNow: $isAvailableNow)';
}


}

/// @nodoc
abstract mixin class _$ProviderProfileCopyWith<$Res> implements $ProviderProfileCopyWith<$Res> {
  factory _$ProviderProfileCopyWith(_ProviderProfile value, $Res Function(_ProviderProfile) _then) = __$ProviderProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String profession, String avatarUrl, double rating, int reviewCount, String hourlyRate, List<String> skills, List<String> portfolio, String? location, String? bio, String? responseTime, int? jobsCompleted, bool isVerified, bool isAvailableNow
});




}
/// @nodoc
class __$ProviderProfileCopyWithImpl<$Res>
    implements _$ProviderProfileCopyWith<$Res> {
  __$ProviderProfileCopyWithImpl(this._self, this._then);

  final _ProviderProfile _self;
  final $Res Function(_ProviderProfile) _then;

/// Create a copy of ProviderProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? profession = null,Object? avatarUrl = null,Object? rating = null,Object? reviewCount = null,Object? hourlyRate = null,Object? skills = null,Object? portfolio = null,Object? location = freezed,Object? bio = freezed,Object? responseTime = freezed,Object? jobsCompleted = freezed,Object? isVerified = null,Object? isAvailableNow = null,}) {
  return _then(_ProviderProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profession: null == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,hourlyRate: null == hourlyRate ? _self.hourlyRate : hourlyRate // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,portfolio: null == portfolio ? _self._portfolio : portfolio // ignore: cast_nullable_to_non_nullable
as List<String>,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,responseTime: freezed == responseTime ? _self.responseTime : responseTime // ignore: cast_nullable_to_non_nullable
as String?,jobsCompleted: freezed == jobsCompleted ? _self.jobsCompleted : jobsCompleted // ignore: cast_nullable_to_non_nullable
as int?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,isAvailableNow: null == isAvailableNow ? _self.isAvailableNow : isAvailableNow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
