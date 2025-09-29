// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_job_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateJobModel {

 String get title; String get description; String get location;@JsonKey(name: 'employment_type') EmploymentType get employmentType;@JsonKey(name: 'salary_min') int get salaryMin;@JsonKey(name: 'salary_max') int get salaryMax; SalaryRangeCurrency get currency;@JsonKey(name: 'posted_by_user') String get postedByUser;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'posted_by_display_name') String get postedByDisplayName;
/// Create a copy of CreateJobModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateJobModelCopyWith<CreateJobModel> get copyWith => _$CreateJobModelCopyWithImpl<CreateJobModel>(this as CreateJobModel, _$identity);

  /// Serializes this CreateJobModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateJobModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.location, location) || other.location == location)&&(identical(other.employmentType, employmentType) || other.employmentType == employmentType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.salaryMax, salaryMax) || other.salaryMax == salaryMax)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.postedByUser, postedByUser) || other.postedByUser == postedByUser)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.postedByDisplayName, postedByDisplayName) || other.postedByDisplayName == postedByDisplayName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,location,employmentType,salaryMin,salaryMax,currency,postedByUser,userId,postedByDisplayName);

@override
String toString() {
  return 'CreateJobModel(title: $title, description: $description, location: $location, employmentType: $employmentType, salaryMin: $salaryMin, salaryMax: $salaryMax, currency: $currency, postedByUser: $postedByUser, userId: $userId, postedByDisplayName: $postedByDisplayName)';
}


}

/// @nodoc
abstract mixin class $CreateJobModelCopyWith<$Res>  {
  factory $CreateJobModelCopyWith(CreateJobModel value, $Res Function(CreateJobModel) _then) = _$CreateJobModelCopyWithImpl;
@useResult
$Res call({
 String title, String description, String location,@JsonKey(name: 'employment_type') EmploymentType employmentType,@JsonKey(name: 'salary_min') int salaryMin,@JsonKey(name: 'salary_max') int salaryMax, SalaryRangeCurrency currency,@JsonKey(name: 'posted_by_user') String postedByUser,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'posted_by_display_name') String postedByDisplayName
});




}
/// @nodoc
class _$CreateJobModelCopyWithImpl<$Res>
    implements $CreateJobModelCopyWith<$Res> {
  _$CreateJobModelCopyWithImpl(this._self, this._then);

  final CreateJobModel _self;
  final $Res Function(CreateJobModel) _then;

/// Create a copy of CreateJobModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,Object? location = null,Object? employmentType = null,Object? salaryMin = null,Object? salaryMax = null,Object? currency = null,Object? postedByUser = null,Object? userId = null,Object? postedByDisplayName = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,employmentType: null == employmentType ? _self.employmentType : employmentType // ignore: cast_nullable_to_non_nullable
as EmploymentType,salaryMin: null == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int,salaryMax: null == salaryMax ? _self.salaryMax : salaryMax // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as SalaryRangeCurrency,postedByUser: null == postedByUser ? _self.postedByUser : postedByUser // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,postedByDisplayName: null == postedByDisplayName ? _self.postedByDisplayName : postedByDisplayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateJobModel].
extension CreateJobModelPatterns on CreateJobModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateJobModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateJobModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateJobModel value)  $default,){
final _that = this;
switch (_that) {
case _CreateJobModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateJobModel value)?  $default,){
final _that = this;
switch (_that) {
case _CreateJobModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String description,  String location, @JsonKey(name: 'employment_type')  EmploymentType employmentType, @JsonKey(name: 'salary_min')  int salaryMin, @JsonKey(name: 'salary_max')  int salaryMax,  SalaryRangeCurrency currency, @JsonKey(name: 'posted_by_user')  String postedByUser, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'posted_by_display_name')  String postedByDisplayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateJobModel() when $default != null:
return $default(_that.title,_that.description,_that.location,_that.employmentType,_that.salaryMin,_that.salaryMax,_that.currency,_that.postedByUser,_that.userId,_that.postedByDisplayName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String description,  String location, @JsonKey(name: 'employment_type')  EmploymentType employmentType, @JsonKey(name: 'salary_min')  int salaryMin, @JsonKey(name: 'salary_max')  int salaryMax,  SalaryRangeCurrency currency, @JsonKey(name: 'posted_by_user')  String postedByUser, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'posted_by_display_name')  String postedByDisplayName)  $default,) {final _that = this;
switch (_that) {
case _CreateJobModel():
return $default(_that.title,_that.description,_that.location,_that.employmentType,_that.salaryMin,_that.salaryMax,_that.currency,_that.postedByUser,_that.userId,_that.postedByDisplayName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String description,  String location, @JsonKey(name: 'employment_type')  EmploymentType employmentType, @JsonKey(name: 'salary_min')  int salaryMin, @JsonKey(name: 'salary_max')  int salaryMax,  SalaryRangeCurrency currency, @JsonKey(name: 'posted_by_user')  String postedByUser, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'posted_by_display_name')  String postedByDisplayName)?  $default,) {final _that = this;
switch (_that) {
case _CreateJobModel() when $default != null:
return $default(_that.title,_that.description,_that.location,_that.employmentType,_that.salaryMin,_that.salaryMax,_that.currency,_that.postedByUser,_that.userId,_that.postedByDisplayName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateJobModel implements CreateJobModel {
  const _CreateJobModel({required this.title, required this.description, required this.location, @JsonKey(name: 'employment_type') required this.employmentType, @JsonKey(name: 'salary_min') required this.salaryMin, @JsonKey(name: 'salary_max') required this.salaryMax, required this.currency, @JsonKey(name: 'posted_by_user') required this.postedByUser, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'posted_by_display_name') required this.postedByDisplayName});
  factory _CreateJobModel.fromJson(Map<String, dynamic> json) => _$CreateJobModelFromJson(json);

@override final  String title;
@override final  String description;
@override final  String location;
@override@JsonKey(name: 'employment_type') final  EmploymentType employmentType;
@override@JsonKey(name: 'salary_min') final  int salaryMin;
@override@JsonKey(name: 'salary_max') final  int salaryMax;
@override final  SalaryRangeCurrency currency;
@override@JsonKey(name: 'posted_by_user') final  String postedByUser;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'posted_by_display_name') final  String postedByDisplayName;

/// Create a copy of CreateJobModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateJobModelCopyWith<_CreateJobModel> get copyWith => __$CreateJobModelCopyWithImpl<_CreateJobModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateJobModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateJobModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.location, location) || other.location == location)&&(identical(other.employmentType, employmentType) || other.employmentType == employmentType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.salaryMax, salaryMax) || other.salaryMax == salaryMax)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.postedByUser, postedByUser) || other.postedByUser == postedByUser)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.postedByDisplayName, postedByDisplayName) || other.postedByDisplayName == postedByDisplayName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,location,employmentType,salaryMin,salaryMax,currency,postedByUser,userId,postedByDisplayName);

@override
String toString() {
  return 'CreateJobModel(title: $title, description: $description, location: $location, employmentType: $employmentType, salaryMin: $salaryMin, salaryMax: $salaryMax, currency: $currency, postedByUser: $postedByUser, userId: $userId, postedByDisplayName: $postedByDisplayName)';
}


}

/// @nodoc
abstract mixin class _$CreateJobModelCopyWith<$Res> implements $CreateJobModelCopyWith<$Res> {
  factory _$CreateJobModelCopyWith(_CreateJobModel value, $Res Function(_CreateJobModel) _then) = __$CreateJobModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String description, String location,@JsonKey(name: 'employment_type') EmploymentType employmentType,@JsonKey(name: 'salary_min') int salaryMin,@JsonKey(name: 'salary_max') int salaryMax, SalaryRangeCurrency currency,@JsonKey(name: 'posted_by_user') String postedByUser,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'posted_by_display_name') String postedByDisplayName
});




}
/// @nodoc
class __$CreateJobModelCopyWithImpl<$Res>
    implements _$CreateJobModelCopyWith<$Res> {
  __$CreateJobModelCopyWithImpl(this._self, this._then);

  final _CreateJobModel _self;
  final $Res Function(_CreateJobModel) _then;

/// Create a copy of CreateJobModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? location = null,Object? employmentType = null,Object? salaryMin = null,Object? salaryMax = null,Object? currency = null,Object? postedByUser = null,Object? userId = null,Object? postedByDisplayName = null,}) {
  return _then(_CreateJobModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,employmentType: null == employmentType ? _self.employmentType : employmentType // ignore: cast_nullable_to_non_nullable
as EmploymentType,salaryMin: null == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int,salaryMax: null == salaryMax ? _self.salaryMax : salaryMax // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as SalaryRangeCurrency,postedByUser: null == postedByUser ? _self.postedByUser : postedByUser // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,postedByDisplayName: null == postedByDisplayName ? _self.postedByDisplayName : postedByDisplayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
