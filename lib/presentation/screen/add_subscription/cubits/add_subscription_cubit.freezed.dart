// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_subscription_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddSubscriptionState {

 BaseStatus<AddSubscriptionState> get status; int? get id; String get name; SubscriptionCategory get category; double get amount; String get currency; BillingCycle get billingCycle; DateTime? get startDate; List<int> get reminderDays; PaymentMethod get paymentMethod; int get colorValue; String? get notes; bool get isEditing;
/// Create a copy of AddSubscriptionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddSubscriptionStateCopyWith<AddSubscriptionState> get copyWith => _$AddSubscriptionStateCopyWithImpl<AddSubscriptionState>(this as AddSubscriptionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddSubscriptionState&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&const DeepCollectionEquality().equals(other.reminderDays, reminderDays)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing));
}


@override
int get hashCode => Object.hash(runtimeType,status,id,name,category,amount,currency,billingCycle,startDate,const DeepCollectionEquality().hash(reminderDays),paymentMethod,colorValue,notes,isEditing);

@override
String toString() {
  return 'AddSubscriptionState(status: $status, id: $id, name: $name, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, startDate: $startDate, reminderDays: $reminderDays, paymentMethod: $paymentMethod, colorValue: $colorValue, notes: $notes, isEditing: $isEditing)';
}


}

/// @nodoc
abstract mixin class $AddSubscriptionStateCopyWith<$Res>  {
  factory $AddSubscriptionStateCopyWith(AddSubscriptionState value, $Res Function(AddSubscriptionState) _then) = _$AddSubscriptionStateCopyWithImpl;
@useResult
$Res call({
 BaseStatus<AddSubscriptionState> status, int? id, String name, SubscriptionCategory category, double amount, String currency, BillingCycle billingCycle, DateTime? startDate, List<int> reminderDays, PaymentMethod paymentMethod, int colorValue, String? notes, bool isEditing
});


$BaseStatusCopyWith<AddSubscriptionState, $Res> get status;

}
/// @nodoc
class _$AddSubscriptionStateCopyWithImpl<$Res>
    implements $AddSubscriptionStateCopyWith<$Res> {
  _$AddSubscriptionStateCopyWithImpl(this._self, this._then);

  final AddSubscriptionState _self;
  final $Res Function(AddSubscriptionState) _then;

/// Create a copy of AddSubscriptionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? id = freezed,Object? name = null,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? startDate = freezed,Object? reminderDays = null,Object? paymentMethod = null,Object? colorValue = null,Object? notes = freezed,Object? isEditing = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BaseStatus<AddSubscriptionState>,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SubscriptionCategory,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,reminderDays: null == reminderDays ? _self.reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AddSubscriptionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<AddSubscriptionState, $Res> get status {
  
  return $BaseStatusCopyWith<AddSubscriptionState, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [AddSubscriptionState].
extension AddSubscriptionStatePatterns on AddSubscriptionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddSubscriptionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddSubscriptionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddSubscriptionState value)  $default,){
final _that = this;
switch (_that) {
case _AddSubscriptionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddSubscriptionState value)?  $default,){
final _that = this;
switch (_that) {
case _AddSubscriptionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseStatus<AddSubscriptionState> status,  int? id,  String name,  SubscriptionCategory category,  double amount,  String currency,  BillingCycle billingCycle,  DateTime? startDate,  List<int> reminderDays,  PaymentMethod paymentMethod,  int colorValue,  String? notes,  bool isEditing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddSubscriptionState() when $default != null:
return $default(_that.status,_that.id,_that.name,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.startDate,_that.reminderDays,_that.paymentMethod,_that.colorValue,_that.notes,_that.isEditing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseStatus<AddSubscriptionState> status,  int? id,  String name,  SubscriptionCategory category,  double amount,  String currency,  BillingCycle billingCycle,  DateTime? startDate,  List<int> reminderDays,  PaymentMethod paymentMethod,  int colorValue,  String? notes,  bool isEditing)  $default,) {final _that = this;
switch (_that) {
case _AddSubscriptionState():
return $default(_that.status,_that.id,_that.name,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.startDate,_that.reminderDays,_that.paymentMethod,_that.colorValue,_that.notes,_that.isEditing);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseStatus<AddSubscriptionState> status,  int? id,  String name,  SubscriptionCategory category,  double amount,  String currency,  BillingCycle billingCycle,  DateTime? startDate,  List<int> reminderDays,  PaymentMethod paymentMethod,  int colorValue,  String? notes,  bool isEditing)?  $default,) {final _that = this;
switch (_that) {
case _AddSubscriptionState() when $default != null:
return $default(_that.status,_that.id,_that.name,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.startDate,_that.reminderDays,_that.paymentMethod,_that.colorValue,_that.notes,_that.isEditing);case _:
  return null;

}
}

}

/// @nodoc


class _AddSubscriptionState extends AddSubscriptionState {
  const _AddSubscriptionState({this.status = const BaseStatus<AddSubscriptionState>.initial(), this.id, this.name = '', this.category = SubscriptionCategory.entertainment, this.amount = 0.0, this.currency = 'USD', this.billingCycle = BillingCycle.monthly, this.startDate, final  List<int> reminderDays = const [1], this.paymentMethod = PaymentMethod.creditCard, this.colorValue = 0xFF2196F3, this.notes, this.isEditing = false}): _reminderDays = reminderDays,super._();
  

@override@JsonKey() final  BaseStatus<AddSubscriptionState> status;
@override final  int? id;
@override@JsonKey() final  String name;
@override@JsonKey() final  SubscriptionCategory category;
@override@JsonKey() final  double amount;
@override@JsonKey() final  String currency;
@override@JsonKey() final  BillingCycle billingCycle;
@override final  DateTime? startDate;
 final  List<int> _reminderDays;
@override@JsonKey() List<int> get reminderDays {
  if (_reminderDays is EqualUnmodifiableListView) return _reminderDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminderDays);
}

@override@JsonKey() final  PaymentMethod paymentMethod;
@override@JsonKey() final  int colorValue;
@override final  String? notes;
@override@JsonKey() final  bool isEditing;

/// Create a copy of AddSubscriptionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddSubscriptionStateCopyWith<_AddSubscriptionState> get copyWith => __$AddSubscriptionStateCopyWithImpl<_AddSubscriptionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddSubscriptionState&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&const DeepCollectionEquality().equals(other._reminderDays, _reminderDays)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing));
}


@override
int get hashCode => Object.hash(runtimeType,status,id,name,category,amount,currency,billingCycle,startDate,const DeepCollectionEquality().hash(_reminderDays),paymentMethod,colorValue,notes,isEditing);

@override
String toString() {
  return 'AddSubscriptionState(status: $status, id: $id, name: $name, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, startDate: $startDate, reminderDays: $reminderDays, paymentMethod: $paymentMethod, colorValue: $colorValue, notes: $notes, isEditing: $isEditing)';
}


}

/// @nodoc
abstract mixin class _$AddSubscriptionStateCopyWith<$Res> implements $AddSubscriptionStateCopyWith<$Res> {
  factory _$AddSubscriptionStateCopyWith(_AddSubscriptionState value, $Res Function(_AddSubscriptionState) _then) = __$AddSubscriptionStateCopyWithImpl;
@override @useResult
$Res call({
 BaseStatus<AddSubscriptionState> status, int? id, String name, SubscriptionCategory category, double amount, String currency, BillingCycle billingCycle, DateTime? startDate, List<int> reminderDays, PaymentMethod paymentMethod, int colorValue, String? notes, bool isEditing
});


@override $BaseStatusCopyWith<AddSubscriptionState, $Res> get status;

}
/// @nodoc
class __$AddSubscriptionStateCopyWithImpl<$Res>
    implements _$AddSubscriptionStateCopyWith<$Res> {
  __$AddSubscriptionStateCopyWithImpl(this._self, this._then);

  final _AddSubscriptionState _self;
  final $Res Function(_AddSubscriptionState) _then;

/// Create a copy of AddSubscriptionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? id = freezed,Object? name = null,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? startDate = freezed,Object? reminderDays = null,Object? paymentMethod = null,Object? colorValue = null,Object? notes = freezed,Object? isEditing = null,}) {
  return _then(_AddSubscriptionState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BaseStatus<AddSubscriptionState>,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SubscriptionCategory,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,reminderDays: null == reminderDays ? _self._reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AddSubscriptionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<AddSubscriptionState, $Res> get status {
  
  return $BaseStatusCopyWith<AddSubscriptionState, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
