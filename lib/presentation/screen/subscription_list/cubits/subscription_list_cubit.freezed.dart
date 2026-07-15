// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_list_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubscriptionListState {

 BaseStatus get status; List<SubscriptionEntity> get subscriptions; String get searchQuery; SubscriptionStatus? get selectedStatus;
/// Create a copy of SubscriptionListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionListStateCopyWith<SubscriptionListState> get copyWith => _$SubscriptionListStateCopyWithImpl<SubscriptionListState>(this as SubscriptionListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.subscriptions, subscriptions)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.selectedStatus, selectedStatus) || other.selectedStatus == selectedStatus));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(subscriptions),searchQuery,selectedStatus);

@override
String toString() {
  return 'SubscriptionListState(status: $status, subscriptions: $subscriptions, searchQuery: $searchQuery, selectedStatus: $selectedStatus)';
}


}

/// @nodoc
abstract mixin class $SubscriptionListStateCopyWith<$Res>  {
  factory $SubscriptionListStateCopyWith(SubscriptionListState value, $Res Function(SubscriptionListState) _then) = _$SubscriptionListStateCopyWithImpl;
@useResult
$Res call({
 BaseStatus status, List<SubscriptionEntity> subscriptions, String searchQuery, SubscriptionStatus? selectedStatus
});


$BaseStatusCopyWith<dynamic, $Res> get status;

}
/// @nodoc
class _$SubscriptionListStateCopyWithImpl<$Res>
    implements $SubscriptionListStateCopyWith<$Res> {
  _$SubscriptionListStateCopyWithImpl(this._self, this._then);

  final SubscriptionListState _self;
  final $Res Function(SubscriptionListState) _then;

/// Create a copy of SubscriptionListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? subscriptions = null,Object? searchQuery = null,Object? selectedStatus = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BaseStatus,subscriptions: null == subscriptions ? _self.subscriptions : subscriptions // ignore: cast_nullable_to_non_nullable
as List<SubscriptionEntity>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,selectedStatus: freezed == selectedStatus ? _self.selectedStatus : selectedStatus // ignore: cast_nullable_to_non_nullable
as SubscriptionStatus?,
  ));
}
/// Create a copy of SubscriptionListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<dynamic, $Res> get status {
  
  return $BaseStatusCopyWith<dynamic, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubscriptionListState].
extension SubscriptionListStatePatterns on SubscriptionListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionListState value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionListState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionListState value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseStatus status,  List<SubscriptionEntity> subscriptions,  String searchQuery,  SubscriptionStatus? selectedStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionListState() when $default != null:
return $default(_that.status,_that.subscriptions,_that.searchQuery,_that.selectedStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseStatus status,  List<SubscriptionEntity> subscriptions,  String searchQuery,  SubscriptionStatus? selectedStatus)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionListState():
return $default(_that.status,_that.subscriptions,_that.searchQuery,_that.selectedStatus);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseStatus status,  List<SubscriptionEntity> subscriptions,  String searchQuery,  SubscriptionStatus? selectedStatus)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionListState() when $default != null:
return $default(_that.status,_that.subscriptions,_that.searchQuery,_that.selectedStatus);case _:
  return null;

}
}

}

/// @nodoc


class _SubscriptionListState extends SubscriptionListState {
  const _SubscriptionListState({this.status = const BaseStatus.initial(), final  List<SubscriptionEntity> subscriptions = const [], this.searchQuery = '', this.selectedStatus = null}): _subscriptions = subscriptions,super._();
  

@override@JsonKey() final  BaseStatus status;
 final  List<SubscriptionEntity> _subscriptions;
@override@JsonKey() List<SubscriptionEntity> get subscriptions {
  if (_subscriptions is EqualUnmodifiableListView) return _subscriptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subscriptions);
}

@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  SubscriptionStatus? selectedStatus;

/// Create a copy of SubscriptionListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionListStateCopyWith<_SubscriptionListState> get copyWith => __$SubscriptionListStateCopyWithImpl<_SubscriptionListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._subscriptions, _subscriptions)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.selectedStatus, selectedStatus) || other.selectedStatus == selectedStatus));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_subscriptions),searchQuery,selectedStatus);

@override
String toString() {
  return 'SubscriptionListState(status: $status, subscriptions: $subscriptions, searchQuery: $searchQuery, selectedStatus: $selectedStatus)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionListStateCopyWith<$Res> implements $SubscriptionListStateCopyWith<$Res> {
  factory _$SubscriptionListStateCopyWith(_SubscriptionListState value, $Res Function(_SubscriptionListState) _then) = __$SubscriptionListStateCopyWithImpl;
@override @useResult
$Res call({
 BaseStatus status, List<SubscriptionEntity> subscriptions, String searchQuery, SubscriptionStatus? selectedStatus
});


@override $BaseStatusCopyWith<dynamic, $Res> get status;

}
/// @nodoc
class __$SubscriptionListStateCopyWithImpl<$Res>
    implements _$SubscriptionListStateCopyWith<$Res> {
  __$SubscriptionListStateCopyWithImpl(this._self, this._then);

  final _SubscriptionListState _self;
  final $Res Function(_SubscriptionListState) _then;

/// Create a copy of SubscriptionListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? subscriptions = null,Object? searchQuery = null,Object? selectedStatus = freezed,}) {
  return _then(_SubscriptionListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BaseStatus,subscriptions: null == subscriptions ? _self._subscriptions : subscriptions // ignore: cast_nullable_to_non_nullable
as List<SubscriptionEntity>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,selectedStatus: freezed == selectedStatus ? _self.selectedStatus : selectedStatus // ignore: cast_nullable_to_non_nullable
as SubscriptionStatus?,
  ));
}

/// Create a copy of SubscriptionListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<dynamic, $Res> get status {
  
  return $BaseStatusCopyWith<dynamic, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
