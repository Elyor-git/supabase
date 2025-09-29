// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_job_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddJobEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddJobEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddJobEvent()';
}


}

/// @nodoc
class $AddJobEventCopyWith<$Res>  {
$AddJobEventCopyWith(AddJobEvent _, $Res Function(AddJobEvent) __);
}


/// Adds pattern-matching-related methods to [AddJobEvent].
extension AddJobEventPatterns on AddJobEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _CreateJob value)?  createJob,TResult Function( _ClearError value)?  clearError,TResult Function( _UpdateJobModel value)?  updateJobModel,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _CreateJob() when createJob != null:
return createJob(_that);case _ClearError() when clearError != null:
return clearError(_that);case _UpdateJobModel() when updateJobModel != null:
return updateJobModel(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _CreateJob value)  createJob,required TResult Function( _ClearError value)  clearError,required TResult Function( _UpdateJobModel value)  updateJobModel,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _CreateJob():
return createJob(_that);case _ClearError():
return clearError(_that);case _UpdateJobModel():
return updateJobModel(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _CreateJob value)?  createJob,TResult? Function( _ClearError value)?  clearError,TResult? Function( _UpdateJobModel value)?  updateJobModel,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _CreateJob() when createJob != null:
return createJob(_that);case _ClearError() when clearError != null:
return clearError(_that);case _UpdateJobModel() when updateJobModel != null:
return updateJobModel(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function()?  createJob,TResult Function()?  clearError,TResult Function( CreateJobModel updated)?  updateJobModel,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _CreateJob() when createJob != null:
return createJob();case _ClearError() when clearError != null:
return clearError();case _UpdateJobModel() when updateJobModel != null:
return updateJobModel(_that.updated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function()  createJob,required TResult Function()  clearError,required TResult Function( CreateJobModel updated)  updateJobModel,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _CreateJob():
return createJob();case _ClearError():
return clearError();case _UpdateJobModel():
return updateJobModel(_that.updated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function()?  createJob,TResult? Function()?  clearError,TResult? Function( CreateJobModel updated)?  updateJobModel,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _CreateJob() when createJob != null:
return createJob();case _ClearError() when clearError != null:
return clearError();case _UpdateJobModel() when updateJobModel != null:
return updateJobModel(_that.updated);case _:
  return null;

}
}

}

/// @nodoc


class _Init implements AddJobEvent {
  const _Init();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Init);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddJobEvent.init()';
}


}




/// @nodoc


class _CreateJob implements AddJobEvent {
  const _CreateJob();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateJob);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddJobEvent.createJob()';
}


}




/// @nodoc


class _ClearError implements AddJobEvent {
  const _ClearError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddJobEvent.clearError()';
}


}




/// @nodoc


class _UpdateJobModel implements AddJobEvent {
  const _UpdateJobModel(this.updated);
  

 final  CreateJobModel updated;

/// Create a copy of AddJobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateJobModelCopyWith<_UpdateJobModel> get copyWith => __$UpdateJobModelCopyWithImpl<_UpdateJobModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateJobModel&&(identical(other.updated, updated) || other.updated == updated));
}


@override
int get hashCode => Object.hash(runtimeType,updated);

@override
String toString() {
  return 'AddJobEvent.updateJobModel(updated: $updated)';
}


}

/// @nodoc
abstract mixin class _$UpdateJobModelCopyWith<$Res> implements $AddJobEventCopyWith<$Res> {
  factory _$UpdateJobModelCopyWith(_UpdateJobModel value, $Res Function(_UpdateJobModel) _then) = __$UpdateJobModelCopyWithImpl;
@useResult
$Res call({
 CreateJobModel updated
});


$CreateJobModelCopyWith<$Res> get updated;

}
/// @nodoc
class __$UpdateJobModelCopyWithImpl<$Res>
    implements _$UpdateJobModelCopyWith<$Res> {
  __$UpdateJobModelCopyWithImpl(this._self, this._then);

  final _UpdateJobModel _self;
  final $Res Function(_UpdateJobModel) _then;

/// Create a copy of AddJobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? updated = null,}) {
  return _then(_UpdateJobModel(
null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as CreateJobModel,
  ));
}

/// Create a copy of AddJobEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateJobModelCopyWith<$Res> get updated {
  
  return $CreateJobModelCopyWith<$Res>(_self.updated, (value) {
    return _then(_self.copyWith(updated: value));
  });
}
}

/// @nodoc
mixin _$AddJobState {

 bool get loading; bool get success; String? get errorMessage; CreateJobModel get jobModel;
/// Create a copy of AddJobState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddJobStateCopyWith<AddJobState> get copyWith => _$AddJobStateCopyWithImpl<AddJobState>(this as AddJobState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddJobState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.success, success) || other.success == success)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.jobModel, jobModel) || other.jobModel == jobModel));
}


@override
int get hashCode => Object.hash(runtimeType,loading,success,errorMessage,jobModel);

@override
String toString() {
  return 'AddJobState(loading: $loading, success: $success, errorMessage: $errorMessage, jobModel: $jobModel)';
}


}

/// @nodoc
abstract mixin class $AddJobStateCopyWith<$Res>  {
  factory $AddJobStateCopyWith(AddJobState value, $Res Function(AddJobState) _then) = _$AddJobStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool success, String? errorMessage, CreateJobModel jobModel
});


$CreateJobModelCopyWith<$Res> get jobModel;

}
/// @nodoc
class _$AddJobStateCopyWithImpl<$Res>
    implements $AddJobStateCopyWith<$Res> {
  _$AddJobStateCopyWithImpl(this._self, this._then);

  final AddJobState _self;
  final $Res Function(AddJobState) _then;

/// Create a copy of AddJobState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? success = null,Object? errorMessage = freezed,Object? jobModel = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,jobModel: null == jobModel ? _self.jobModel : jobModel // ignore: cast_nullable_to_non_nullable
as CreateJobModel,
  ));
}
/// Create a copy of AddJobState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateJobModelCopyWith<$Res> get jobModel {
  
  return $CreateJobModelCopyWith<$Res>(_self.jobModel, (value) {
    return _then(_self.copyWith(jobModel: value));
  });
}
}


/// Adds pattern-matching-related methods to [AddJobState].
extension AddJobStatePatterns on AddJobState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool loading,  bool success,  String? errorMessage,  CreateJobModel jobModel)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loading,_that.success,_that.errorMessage,_that.jobModel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool loading,  bool success,  String? errorMessage,  CreateJobModel jobModel)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loading,_that.success,_that.errorMessage,_that.jobModel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool loading,  bool success,  String? errorMessage,  CreateJobModel jobModel)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loading,_that.success,_that.errorMessage,_that.jobModel);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AddJobState {
  const _Initial({this.loading = false, this.success = false, this.errorMessage = null, this.jobModel = const CreateJobModel(userId: '', title: '', location: '', description: '', employmentType: EmploymentType.full_time, salaryMin: 0, salaryMax: 0, currency: SalaryRangeCurrency.sum, postedByUser: '', postedByDisplayName: '')});
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool success;
@override@JsonKey() final  String? errorMessage;
@override@JsonKey() final  CreateJobModel jobModel;

/// Create a copy of AddJobState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.success, success) || other.success == success)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.jobModel, jobModel) || other.jobModel == jobModel));
}


@override
int get hashCode => Object.hash(runtimeType,loading,success,errorMessage,jobModel);

@override
String toString() {
  return 'AddJobState.initial(loading: $loading, success: $success, errorMessage: $errorMessage, jobModel: $jobModel)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $AddJobStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool success, String? errorMessage, CreateJobModel jobModel
});


@override $CreateJobModelCopyWith<$Res> get jobModel;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of AddJobState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? success = null,Object? errorMessage = freezed,Object? jobModel = null,}) {
  return _then(_Initial(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,jobModel: null == jobModel ? _self.jobModel : jobModel // ignore: cast_nullable_to_non_nullable
as CreateJobModel,
  ));
}

/// Create a copy of AddJobState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateJobModelCopyWith<$Res> get jobModel {
  
  return $CreateJobModelCopyWith<$Res>(_self.jobModel, (value) {
    return _then(_self.copyWith(jobModel: value));
  });
}
}

// dart format on
