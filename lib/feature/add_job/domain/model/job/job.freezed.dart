// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Job {

 int get id;@JsonKey(name: 'posted_by_user') String get postedByUser;@JsonKey(name: 'posted_by_display_name') String get postedByDisplayName; String get title; String get description; String get location;@JsonKey(name: 'employment_type') String get employmentType;@JsonKey(name: 'salary_min') int get salaryMin;@JsonKey(name: 'salary_max') int get salaryMax; String get currency; String get status;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt; String? get searchTsv;@JsonKey(name: 'user_id') String get userId;
/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobCopyWith<Job> get copyWith => _$JobCopyWithImpl<Job>(this as Job, _$identity);

  /// Serializes this Job to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Job&&(identical(other.id, id) || other.id == id)&&(identical(other.postedByUser, postedByUser) || other.postedByUser == postedByUser)&&(identical(other.postedByDisplayName, postedByDisplayName) || other.postedByDisplayName == postedByDisplayName)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.location, location) || other.location == location)&&(identical(other.employmentType, employmentType) || other.employmentType == employmentType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.salaryMax, salaryMax) || other.salaryMax == salaryMax)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.searchTsv, searchTsv) || other.searchTsv == searchTsv)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,postedByUser,postedByDisplayName,title,description,location,employmentType,salaryMin,salaryMax,currency,status,createdAt,updatedAt,searchTsv,userId);

@override
String toString() {
  return 'Job(id: $id, postedByUser: $postedByUser, postedByDisplayName: $postedByDisplayName, title: $title, description: $description, location: $location, employmentType: $employmentType, salaryMin: $salaryMin, salaryMax: $salaryMax, currency: $currency, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, searchTsv: $searchTsv, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $JobCopyWith<$Res>  {
  factory $JobCopyWith(Job value, $Res Function(Job) _then) = _$JobCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'posted_by_user') String postedByUser,@JsonKey(name: 'posted_by_display_name') String postedByDisplayName, String title, String description, String location,@JsonKey(name: 'employment_type') String employmentType,@JsonKey(name: 'salary_min') int salaryMin,@JsonKey(name: 'salary_max') int salaryMax, String currency, String status,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt, String? searchTsv,@JsonKey(name: 'user_id') String userId
});




}
/// @nodoc
class _$JobCopyWithImpl<$Res>
    implements $JobCopyWith<$Res> {
  _$JobCopyWithImpl(this._self, this._then);

  final Job _self;
  final $Res Function(Job) _then;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? postedByUser = null,Object? postedByDisplayName = null,Object? title = null,Object? description = null,Object? location = null,Object? employmentType = null,Object? salaryMin = null,Object? salaryMax = null,Object? currency = null,Object? status = null,Object? createdAt = null,Object? updatedAt = null,Object? searchTsv = freezed,Object? userId = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,postedByUser: null == postedByUser ? _self.postedByUser : postedByUser // ignore: cast_nullable_to_non_nullable
as String,postedByDisplayName: null == postedByDisplayName ? _self.postedByDisplayName : postedByDisplayName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,employmentType: null == employmentType ? _self.employmentType : employmentType // ignore: cast_nullable_to_non_nullable
as String,salaryMin: null == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int,salaryMax: null == salaryMax ? _self.salaryMax : salaryMax // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,searchTsv: freezed == searchTsv ? _self.searchTsv : searchTsv // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Job].
extension JobPatterns on Job {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Job value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Job() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Job value)  $default,){
final _that = this;
switch (_that) {
case _Job():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Job value)?  $default,){
final _that = this;
switch (_that) {
case _Job() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'posted_by_user')  String postedByUser, @JsonKey(name: 'posted_by_display_name')  String postedByDisplayName,  String title,  String description,  String location, @JsonKey(name: 'employment_type')  String employmentType, @JsonKey(name: 'salary_min')  int salaryMin, @JsonKey(name: 'salary_max')  int salaryMax,  String currency,  String status, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  String? searchTsv, @JsonKey(name: 'user_id')  String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Job() when $default != null:
return $default(_that.id,_that.postedByUser,_that.postedByDisplayName,_that.title,_that.description,_that.location,_that.employmentType,_that.salaryMin,_that.salaryMax,_that.currency,_that.status,_that.createdAt,_that.updatedAt,_that.searchTsv,_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'posted_by_user')  String postedByUser, @JsonKey(name: 'posted_by_display_name')  String postedByDisplayName,  String title,  String description,  String location, @JsonKey(name: 'employment_type')  String employmentType, @JsonKey(name: 'salary_min')  int salaryMin, @JsonKey(name: 'salary_max')  int salaryMax,  String currency,  String status, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  String? searchTsv, @JsonKey(name: 'user_id')  String userId)  $default,) {final _that = this;
switch (_that) {
case _Job():
return $default(_that.id,_that.postedByUser,_that.postedByDisplayName,_that.title,_that.description,_that.location,_that.employmentType,_that.salaryMin,_that.salaryMax,_that.currency,_that.status,_that.createdAt,_that.updatedAt,_that.searchTsv,_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'posted_by_user')  String postedByUser, @JsonKey(name: 'posted_by_display_name')  String postedByDisplayName,  String title,  String description,  String location, @JsonKey(name: 'employment_type')  String employmentType, @JsonKey(name: 'salary_min')  int salaryMin, @JsonKey(name: 'salary_max')  int salaryMax,  String currency,  String status, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  String? searchTsv, @JsonKey(name: 'user_id')  String userId)?  $default,) {final _that = this;
switch (_that) {
case _Job() when $default != null:
return $default(_that.id,_that.postedByUser,_that.postedByDisplayName,_that.title,_that.description,_that.location,_that.employmentType,_that.salaryMin,_that.salaryMax,_that.currency,_that.status,_that.createdAt,_that.updatedAt,_that.searchTsv,_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Job implements Job {
  const _Job({required this.id, @JsonKey(name: 'posted_by_user') required this.postedByUser, @JsonKey(name: 'posted_by_display_name') required this.postedByDisplayName, required this.title, required this.description, required this.location, @JsonKey(name: 'employment_type') required this.employmentType, @JsonKey(name: 'salary_min') required this.salaryMin, @JsonKey(name: 'salary_max') required this.salaryMax, required this.currency, required this.status, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, this.searchTsv, @JsonKey(name: 'user_id') required this.userId});
  factory _Job.fromJson(Map<String, dynamic> json) => _$JobFromJson(json);

@override final  int id;
@override@JsonKey(name: 'posted_by_user') final  String postedByUser;
@override@JsonKey(name: 'posted_by_display_name') final  String postedByDisplayName;
@override final  String title;
@override final  String description;
@override final  String location;
@override@JsonKey(name: 'employment_type') final  String employmentType;
@override@JsonKey(name: 'salary_min') final  int salaryMin;
@override@JsonKey(name: 'salary_max') final  int salaryMax;
@override final  String currency;
@override final  String status;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override final  String? searchTsv;
@override@JsonKey(name: 'user_id') final  String userId;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobCopyWith<_Job> get copyWith => __$JobCopyWithImpl<_Job>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Job&&(identical(other.id, id) || other.id == id)&&(identical(other.postedByUser, postedByUser) || other.postedByUser == postedByUser)&&(identical(other.postedByDisplayName, postedByDisplayName) || other.postedByDisplayName == postedByDisplayName)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.location, location) || other.location == location)&&(identical(other.employmentType, employmentType) || other.employmentType == employmentType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.salaryMax, salaryMax) || other.salaryMax == salaryMax)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.searchTsv, searchTsv) || other.searchTsv == searchTsv)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,postedByUser,postedByDisplayName,title,description,location,employmentType,salaryMin,salaryMax,currency,status,createdAt,updatedAt,searchTsv,userId);

@override
String toString() {
  return 'Job(id: $id, postedByUser: $postedByUser, postedByDisplayName: $postedByDisplayName, title: $title, description: $description, location: $location, employmentType: $employmentType, salaryMin: $salaryMin, salaryMax: $salaryMax, currency: $currency, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, searchTsv: $searchTsv, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$JobCopyWith<$Res> implements $JobCopyWith<$Res> {
  factory _$JobCopyWith(_Job value, $Res Function(_Job) _then) = __$JobCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'posted_by_user') String postedByUser,@JsonKey(name: 'posted_by_display_name') String postedByDisplayName, String title, String description, String location,@JsonKey(name: 'employment_type') String employmentType,@JsonKey(name: 'salary_min') int salaryMin,@JsonKey(name: 'salary_max') int salaryMax, String currency, String status,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt, String? searchTsv,@JsonKey(name: 'user_id') String userId
});




}
/// @nodoc
class __$JobCopyWithImpl<$Res>
    implements _$JobCopyWith<$Res> {
  __$JobCopyWithImpl(this._self, this._then);

  final _Job _self;
  final $Res Function(_Job) _then;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? postedByUser = null,Object? postedByDisplayName = null,Object? title = null,Object? description = null,Object? location = null,Object? employmentType = null,Object? salaryMin = null,Object? salaryMax = null,Object? currency = null,Object? status = null,Object? createdAt = null,Object? updatedAt = null,Object? searchTsv = freezed,Object? userId = null,}) {
  return _then(_Job(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,postedByUser: null == postedByUser ? _self.postedByUser : postedByUser // ignore: cast_nullable_to_non_nullable
as String,postedByDisplayName: null == postedByDisplayName ? _self.postedByDisplayName : postedByDisplayName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,employmentType: null == employmentType ? _self.employmentType : employmentType // ignore: cast_nullable_to_non_nullable
as String,salaryMin: null == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int,salaryMax: null == salaryMax ? _self.salaryMax : salaryMax // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,searchTsv: freezed == searchTsv ? _self.searchTsv : searchTsv // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
