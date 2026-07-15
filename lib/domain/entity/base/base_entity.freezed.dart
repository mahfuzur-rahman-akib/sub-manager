// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'base_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginEntity {

 String get email; String get pin;
/// Create a copy of LoginEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginEntityCopyWith<LoginEntity> get copyWith => _$LoginEntityCopyWithImpl<LoginEntity>(this as LoginEntity, _$identity);

  /// Serializes this LoginEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEntity&&(identical(other.email, email) || other.email == email)&&(identical(other.pin, pin) || other.pin == pin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,pin);

@override
String toString() {
  return 'LoginEntity(email: $email, pin: $pin)';
}


}

/// @nodoc
abstract mixin class $LoginEntityCopyWith<$Res>  {
  factory $LoginEntityCopyWith(LoginEntity value, $Res Function(LoginEntity) _then) = _$LoginEntityCopyWithImpl;
@useResult
$Res call({
 String email, String pin
});




}
/// @nodoc
class _$LoginEntityCopyWithImpl<$Res>
    implements $LoginEntityCopyWith<$Res> {
  _$LoginEntityCopyWithImpl(this._self, this._then);

  final LoginEntity _self;
  final $Res Function(LoginEntity) _then;

/// Create a copy of LoginEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? pin = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginEntity].
extension LoginEntityPatterns on LoginEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginEntity value)  $default,){
final _that = this;
switch (_that) {
case _LoginEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginEntity value)?  $default,){
final _that = this;
switch (_that) {
case _LoginEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String pin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginEntity() when $default != null:
return $default(_that.email,_that.pin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String pin)  $default,) {final _that = this;
switch (_that) {
case _LoginEntity():
return $default(_that.email,_that.pin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String pin)?  $default,) {final _that = this;
switch (_that) {
case _LoginEntity() when $default != null:
return $default(_that.email,_that.pin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginEntity implements LoginEntity {
  const _LoginEntity({required this.email, required this.pin});
  factory _LoginEntity.fromJson(Map<String, dynamic> json) => _$LoginEntityFromJson(json);

@override final  String email;
@override final  String pin;

/// Create a copy of LoginEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginEntityCopyWith<_LoginEntity> get copyWith => __$LoginEntityCopyWithImpl<_LoginEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginEntity&&(identical(other.email, email) || other.email == email)&&(identical(other.pin, pin) || other.pin == pin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,pin);

@override
String toString() {
  return 'LoginEntity(email: $email, pin: $pin)';
}


}

/// @nodoc
abstract mixin class _$LoginEntityCopyWith<$Res> implements $LoginEntityCopyWith<$Res> {
  factory _$LoginEntityCopyWith(_LoginEntity value, $Res Function(_LoginEntity) _then) = __$LoginEntityCopyWithImpl;
@override @useResult
$Res call({
 String email, String pin
});




}
/// @nodoc
class __$LoginEntityCopyWithImpl<$Res>
    implements _$LoginEntityCopyWith<$Res> {
  __$LoginEntityCopyWithImpl(this._self, this._then);

  final _LoginEntity _self;
  final $Res Function(_LoginEntity) _then;

/// Create a copy of LoginEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? pin = null,}) {
  return _then(_LoginEntity(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$UserEntity {

 String get name; String get email; String get address; String get city; double get latitude; double get longitude;
/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEntityCopyWith<UserEntity> get copyWith => _$UserEntityCopyWithImpl<UserEntity>(this as UserEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEntity&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,address,city,latitude,longitude);

@override
String toString() {
  return 'UserEntity(name: $name, email: $email, address: $address, city: $city, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class $UserEntityCopyWith<$Res>  {
  factory $UserEntityCopyWith(UserEntity value, $Res Function(UserEntity) _then) = _$UserEntityCopyWithImpl;
@useResult
$Res call({
 String name, String email, String address, String city, double latitude, double longitude
});




}
/// @nodoc
class _$UserEntityCopyWithImpl<$Res>
    implements $UserEntityCopyWith<$Res> {
  _$UserEntityCopyWithImpl(this._self, this._then);

  final UserEntity _self;
  final $Res Function(UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? address = null,Object? city = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [UserEntity].
extension UserEntityPatterns on UserEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email,  String address,  String city,  double latitude,  double longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.name,_that.email,_that.address,_that.city,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email,  String address,  String city,  double latitude,  double longitude)  $default,) {final _that = this;
switch (_that) {
case _UserEntity():
return $default(_that.name,_that.email,_that.address,_that.city,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email,  String address,  String city,  double latitude,  double longitude)?  $default,) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.name,_that.email,_that.address,_that.city,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc


class _UserEntity implements UserEntity {
  const _UserEntity({required this.name, required this.email, required this.address, required this.city, required this.latitude, required this.longitude});
  

@override final  String name;
@override final  String email;
@override final  String address;
@override final  String city;
@override final  double latitude;
@override final  double longitude;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEntityCopyWith<_UserEntity> get copyWith => __$UserEntityCopyWithImpl<_UserEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEntity&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,address,city,latitude,longitude);

@override
String toString() {
  return 'UserEntity(name: $name, email: $email, address: $address, city: $city, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$UserEntityCopyWith<$Res> implements $UserEntityCopyWith<$Res> {
  factory _$UserEntityCopyWith(_UserEntity value, $Res Function(_UserEntity) _then) = __$UserEntityCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, String address, String city, double latitude, double longitude
});




}
/// @nodoc
class __$UserEntityCopyWithImpl<$Res>
    implements _$UserEntityCopyWith<$Res> {
  __$UserEntityCopyWithImpl(this._self, this._then);

  final _UserEntity _self;
  final $Res Function(_UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? address = null,Object? city = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(_UserEntity(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$SubscriptionEntity {

 int get id; String get name; String? get icon; SubscriptionCategory get category; double get amount; String get currency; BillingCycle get billingCycle; int? get customCycleDays; DateTime get startDate; DateTime get nextRenewalDate; List<int> get reminderDays; PaymentMethod get paymentMethod; int get colorValue; String? get notes; SubscriptionStatus get status; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of SubscriptionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionEntityCopyWith<SubscriptionEntity> get copyWith => _$SubscriptionEntityCopyWithImpl<SubscriptionEntity>(this as SubscriptionEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.customCycleDays, customCycleDays) || other.customCycleDays == customCycleDays)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.nextRenewalDate, nextRenewalDate) || other.nextRenewalDate == nextRenewalDate)&&const DeepCollectionEquality().equals(other.reminderDays, reminderDays)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,icon,category,amount,currency,billingCycle,customCycleDays,startDate,nextRenewalDate,const DeepCollectionEquality().hash(reminderDays),paymentMethod,colorValue,notes,status,createdAt,updatedAt);

@override
String toString() {
  return 'SubscriptionEntity(id: $id, name: $name, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customCycleDays: $customCycleDays, startDate: $startDate, nextRenewalDate: $nextRenewalDate, reminderDays: $reminderDays, paymentMethod: $paymentMethod, colorValue: $colorValue, notes: $notes, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SubscriptionEntityCopyWith<$Res>  {
  factory $SubscriptionEntityCopyWith(SubscriptionEntity value, $Res Function(SubscriptionEntity) _then) = _$SubscriptionEntityCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? icon, SubscriptionCategory category, double amount, String currency, BillingCycle billingCycle, int? customCycleDays, DateTime startDate, DateTime nextRenewalDate, List<int> reminderDays, PaymentMethod paymentMethod, int colorValue, String? notes, SubscriptionStatus status, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$SubscriptionEntityCopyWithImpl<$Res>
    implements $SubscriptionEntityCopyWith<$Res> {
  _$SubscriptionEntityCopyWithImpl(this._self, this._then);

  final SubscriptionEntity _self;
  final $Res Function(SubscriptionEntity) _then;

/// Create a copy of SubscriptionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? icon = freezed,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customCycleDays = freezed,Object? startDate = null,Object? nextRenewalDate = null,Object? reminderDays = null,Object? paymentMethod = null,Object? colorValue = null,Object? notes = freezed,Object? status = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SubscriptionCategory,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,customCycleDays: freezed == customCycleDays ? _self.customCycleDays : customCycleDays // ignore: cast_nullable_to_non_nullable
as int?,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,nextRenewalDate: null == nextRenewalDate ? _self.nextRenewalDate : nextRenewalDate // ignore: cast_nullable_to_non_nullable
as DateTime,reminderDays: null == reminderDays ? _self.reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SubscriptionStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionEntity].
extension SubscriptionEntityPatterns on SubscriptionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionEntity value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? icon,  SubscriptionCategory category,  double amount,  String currency,  BillingCycle billingCycle,  int? customCycleDays,  DateTime startDate,  DateTime nextRenewalDate,  List<int> reminderDays,  PaymentMethod paymentMethod,  int colorValue,  String? notes,  SubscriptionStatus status,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionEntity() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customCycleDays,_that.startDate,_that.nextRenewalDate,_that.reminderDays,_that.paymentMethod,_that.colorValue,_that.notes,_that.status,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? icon,  SubscriptionCategory category,  double amount,  String currency,  BillingCycle billingCycle,  int? customCycleDays,  DateTime startDate,  DateTime nextRenewalDate,  List<int> reminderDays,  PaymentMethod paymentMethod,  int colorValue,  String? notes,  SubscriptionStatus status,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionEntity():
return $default(_that.id,_that.name,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customCycleDays,_that.startDate,_that.nextRenewalDate,_that.reminderDays,_that.paymentMethod,_that.colorValue,_that.notes,_that.status,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? icon,  SubscriptionCategory category,  double amount,  String currency,  BillingCycle billingCycle,  int? customCycleDays,  DateTime startDate,  DateTime nextRenewalDate,  List<int> reminderDays,  PaymentMethod paymentMethod,  int colorValue,  String? notes,  SubscriptionStatus status,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionEntity() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customCycleDays,_that.startDate,_that.nextRenewalDate,_that.reminderDays,_that.paymentMethod,_that.colorValue,_that.notes,_that.status,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SubscriptionEntity implements SubscriptionEntity {
  const _SubscriptionEntity({required this.id, required this.name, required this.icon, required this.category, required this.amount, required this.currency, required this.billingCycle, required this.customCycleDays, required this.startDate, required this.nextRenewalDate, required final  List<int> reminderDays, required this.paymentMethod, required this.colorValue, required this.notes, required this.status, required this.createdAt, required this.updatedAt}): _reminderDays = reminderDays;
  

@override final  int id;
@override final  String name;
@override final  String? icon;
@override final  SubscriptionCategory category;
@override final  double amount;
@override final  String currency;
@override final  BillingCycle billingCycle;
@override final  int? customCycleDays;
@override final  DateTime startDate;
@override final  DateTime nextRenewalDate;
 final  List<int> _reminderDays;
@override List<int> get reminderDays {
  if (_reminderDays is EqualUnmodifiableListView) return _reminderDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminderDays);
}

@override final  PaymentMethod paymentMethod;
@override final  int colorValue;
@override final  String? notes;
@override final  SubscriptionStatus status;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of SubscriptionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionEntityCopyWith<_SubscriptionEntity> get copyWith => __$SubscriptionEntityCopyWithImpl<_SubscriptionEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.customCycleDays, customCycleDays) || other.customCycleDays == customCycleDays)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.nextRenewalDate, nextRenewalDate) || other.nextRenewalDate == nextRenewalDate)&&const DeepCollectionEquality().equals(other._reminderDays, _reminderDays)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,icon,category,amount,currency,billingCycle,customCycleDays,startDate,nextRenewalDate,const DeepCollectionEquality().hash(_reminderDays),paymentMethod,colorValue,notes,status,createdAt,updatedAt);

@override
String toString() {
  return 'SubscriptionEntity(id: $id, name: $name, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customCycleDays: $customCycleDays, startDate: $startDate, nextRenewalDate: $nextRenewalDate, reminderDays: $reminderDays, paymentMethod: $paymentMethod, colorValue: $colorValue, notes: $notes, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionEntityCopyWith<$Res> implements $SubscriptionEntityCopyWith<$Res> {
  factory _$SubscriptionEntityCopyWith(_SubscriptionEntity value, $Res Function(_SubscriptionEntity) _then) = __$SubscriptionEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? icon, SubscriptionCategory category, double amount, String currency, BillingCycle billingCycle, int? customCycleDays, DateTime startDate, DateTime nextRenewalDate, List<int> reminderDays, PaymentMethod paymentMethod, int colorValue, String? notes, SubscriptionStatus status, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$SubscriptionEntityCopyWithImpl<$Res>
    implements _$SubscriptionEntityCopyWith<$Res> {
  __$SubscriptionEntityCopyWithImpl(this._self, this._then);

  final _SubscriptionEntity _self;
  final $Res Function(_SubscriptionEntity) _then;

/// Create a copy of SubscriptionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? icon = freezed,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customCycleDays = freezed,Object? startDate = null,Object? nextRenewalDate = null,Object? reminderDays = null,Object? paymentMethod = null,Object? colorValue = null,Object? notes = freezed,Object? status = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_SubscriptionEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SubscriptionCategory,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,customCycleDays: freezed == customCycleDays ? _self.customCycleDays : customCycleDays // ignore: cast_nullable_to_non_nullable
as int?,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,nextRenewalDate: null == nextRenewalDate ? _self.nextRenewalDate : nextRenewalDate // ignore: cast_nullable_to_non_nullable
as DateTime,reminderDays: null == reminderDays ? _self._reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SubscriptionStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$PaymentHistoryEntity {

 int get id; int get subscriptionId; DateTime get paymentDate; double get amount; String get currency; PaymentStatus get status; String? get note; DateTime get createdAt;
/// Create a copy of PaymentHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentHistoryEntityCopyWith<PaymentHistoryEntity> get copyWith => _$PaymentHistoryEntityCopyWithImpl<PaymentHistoryEntity>(this as PaymentHistoryEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentHistoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.subscriptionId, subscriptionId) || other.subscriptionId == subscriptionId)&&(identical(other.paymentDate, paymentDate) || other.paymentDate == paymentDate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.status, status) || other.status == status)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,subscriptionId,paymentDate,amount,currency,status,note,createdAt);

@override
String toString() {
  return 'PaymentHistoryEntity(id: $id, subscriptionId: $subscriptionId, paymentDate: $paymentDate, amount: $amount, currency: $currency, status: $status, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PaymentHistoryEntityCopyWith<$Res>  {
  factory $PaymentHistoryEntityCopyWith(PaymentHistoryEntity value, $Res Function(PaymentHistoryEntity) _then) = _$PaymentHistoryEntityCopyWithImpl;
@useResult
$Res call({
 int id, int subscriptionId, DateTime paymentDate, double amount, String currency, PaymentStatus status, String? note, DateTime createdAt
});




}
/// @nodoc
class _$PaymentHistoryEntityCopyWithImpl<$Res>
    implements $PaymentHistoryEntityCopyWith<$Res> {
  _$PaymentHistoryEntityCopyWithImpl(this._self, this._then);

  final PaymentHistoryEntity _self;
  final $Res Function(PaymentHistoryEntity) _then;

/// Create a copy of PaymentHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? subscriptionId = null,Object? paymentDate = null,Object? amount = null,Object? currency = null,Object? status = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,subscriptionId: null == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as int,paymentDate: null == paymentDate ? _self.paymentDate : paymentDate // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentStatus,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentHistoryEntity].
extension PaymentHistoryEntityPatterns on PaymentHistoryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentHistoryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentHistoryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentHistoryEntity value)  $default,){
final _that = this;
switch (_that) {
case _PaymentHistoryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentHistoryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentHistoryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int subscriptionId,  DateTime paymentDate,  double amount,  String currency,  PaymentStatus status,  String? note,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentHistoryEntity() when $default != null:
return $default(_that.id,_that.subscriptionId,_that.paymentDate,_that.amount,_that.currency,_that.status,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int subscriptionId,  DateTime paymentDate,  double amount,  String currency,  PaymentStatus status,  String? note,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PaymentHistoryEntity():
return $default(_that.id,_that.subscriptionId,_that.paymentDate,_that.amount,_that.currency,_that.status,_that.note,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int subscriptionId,  DateTime paymentDate,  double amount,  String currency,  PaymentStatus status,  String? note,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PaymentHistoryEntity() when $default != null:
return $default(_that.id,_that.subscriptionId,_that.paymentDate,_that.amount,_that.currency,_that.status,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentHistoryEntity implements PaymentHistoryEntity {
  const _PaymentHistoryEntity({required this.id, required this.subscriptionId, required this.paymentDate, required this.amount, required this.currency, required this.status, required this.note, required this.createdAt});
  

@override final  int id;
@override final  int subscriptionId;
@override final  DateTime paymentDate;
@override final  double amount;
@override final  String currency;
@override final  PaymentStatus status;
@override final  String? note;
@override final  DateTime createdAt;

/// Create a copy of PaymentHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentHistoryEntityCopyWith<_PaymentHistoryEntity> get copyWith => __$PaymentHistoryEntityCopyWithImpl<_PaymentHistoryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentHistoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.subscriptionId, subscriptionId) || other.subscriptionId == subscriptionId)&&(identical(other.paymentDate, paymentDate) || other.paymentDate == paymentDate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.status, status) || other.status == status)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,subscriptionId,paymentDate,amount,currency,status,note,createdAt);

@override
String toString() {
  return 'PaymentHistoryEntity(id: $id, subscriptionId: $subscriptionId, paymentDate: $paymentDate, amount: $amount, currency: $currency, status: $status, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PaymentHistoryEntityCopyWith<$Res> implements $PaymentHistoryEntityCopyWith<$Res> {
  factory _$PaymentHistoryEntityCopyWith(_PaymentHistoryEntity value, $Res Function(_PaymentHistoryEntity) _then) = __$PaymentHistoryEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, int subscriptionId, DateTime paymentDate, double amount, String currency, PaymentStatus status, String? note, DateTime createdAt
});




}
/// @nodoc
class __$PaymentHistoryEntityCopyWithImpl<$Res>
    implements _$PaymentHistoryEntityCopyWith<$Res> {
  __$PaymentHistoryEntityCopyWithImpl(this._self, this._then);

  final _PaymentHistoryEntity _self;
  final $Res Function(_PaymentHistoryEntity) _then;

/// Create a copy of PaymentHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? subscriptionId = null,Object? paymentDate = null,Object? amount = null,Object? currency = null,Object? status = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(_PaymentHistoryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,subscriptionId: null == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as int,paymentDate: null == paymentDate ? _self.paymentDate : paymentDate // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentStatus,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$AppSettingsEntity {

 bool get isOnboardingCompleted; String get themeMode; String get defaultCurrency; List<int> get defaultReminderDays; bool get notificationsEnabled;
/// Create a copy of AppSettingsEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsEntityCopyWith<AppSettingsEntity> get copyWith => _$AppSettingsEntityCopyWithImpl<AppSettingsEntity>(this as AppSettingsEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsEntity&&(identical(other.isOnboardingCompleted, isOnboardingCompleted) || other.isOnboardingCompleted == isOnboardingCompleted)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.defaultCurrency, defaultCurrency) || other.defaultCurrency == defaultCurrency)&&const DeepCollectionEquality().equals(other.defaultReminderDays, defaultReminderDays)&&(identical(other.notificationsEnabled, notificationsEnabled) || other.notificationsEnabled == notificationsEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,isOnboardingCompleted,themeMode,defaultCurrency,const DeepCollectionEquality().hash(defaultReminderDays),notificationsEnabled);

@override
String toString() {
  return 'AppSettingsEntity(isOnboardingCompleted: $isOnboardingCompleted, themeMode: $themeMode, defaultCurrency: $defaultCurrency, defaultReminderDays: $defaultReminderDays, notificationsEnabled: $notificationsEnabled)';
}


}

/// @nodoc
abstract mixin class $AppSettingsEntityCopyWith<$Res>  {
  factory $AppSettingsEntityCopyWith(AppSettingsEntity value, $Res Function(AppSettingsEntity) _then) = _$AppSettingsEntityCopyWithImpl;
@useResult
$Res call({
 bool isOnboardingCompleted, String themeMode, String defaultCurrency, List<int> defaultReminderDays, bool notificationsEnabled
});




}
/// @nodoc
class _$AppSettingsEntityCopyWithImpl<$Res>
    implements $AppSettingsEntityCopyWith<$Res> {
  _$AppSettingsEntityCopyWithImpl(this._self, this._then);

  final AppSettingsEntity _self;
  final $Res Function(AppSettingsEntity) _then;

/// Create a copy of AppSettingsEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isOnboardingCompleted = null,Object? themeMode = null,Object? defaultCurrency = null,Object? defaultReminderDays = null,Object? notificationsEnabled = null,}) {
  return _then(_self.copyWith(
isOnboardingCompleted: null == isOnboardingCompleted ? _self.isOnboardingCompleted : isOnboardingCompleted // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as String,defaultCurrency: null == defaultCurrency ? _self.defaultCurrency : defaultCurrency // ignore: cast_nullable_to_non_nullable
as String,defaultReminderDays: null == defaultReminderDays ? _self.defaultReminderDays : defaultReminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,notificationsEnabled: null == notificationsEnabled ? _self.notificationsEnabled : notificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettingsEntity].
extension AppSettingsEntityPatterns on AppSettingsEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettingsEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettingsEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettingsEntity value)  $default,){
final _that = this;
switch (_that) {
case _AppSettingsEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettingsEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettingsEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isOnboardingCompleted,  String themeMode,  String defaultCurrency,  List<int> defaultReminderDays,  bool notificationsEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettingsEntity() when $default != null:
return $default(_that.isOnboardingCompleted,_that.themeMode,_that.defaultCurrency,_that.defaultReminderDays,_that.notificationsEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isOnboardingCompleted,  String themeMode,  String defaultCurrency,  List<int> defaultReminderDays,  bool notificationsEnabled)  $default,) {final _that = this;
switch (_that) {
case _AppSettingsEntity():
return $default(_that.isOnboardingCompleted,_that.themeMode,_that.defaultCurrency,_that.defaultReminderDays,_that.notificationsEnabled);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isOnboardingCompleted,  String themeMode,  String defaultCurrency,  List<int> defaultReminderDays,  bool notificationsEnabled)?  $default,) {final _that = this;
switch (_that) {
case _AppSettingsEntity() when $default != null:
return $default(_that.isOnboardingCompleted,_that.themeMode,_that.defaultCurrency,_that.defaultReminderDays,_that.notificationsEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _AppSettingsEntity implements AppSettingsEntity {
  const _AppSettingsEntity({this.isOnboardingCompleted = false, this.themeMode = 'system', this.defaultCurrency = 'USD', final  List<int> defaultReminderDays = const [1], this.notificationsEnabled = true}): _defaultReminderDays = defaultReminderDays;
  

@override@JsonKey() final  bool isOnboardingCompleted;
@override@JsonKey() final  String themeMode;
@override@JsonKey() final  String defaultCurrency;
 final  List<int> _defaultReminderDays;
@override@JsonKey() List<int> get defaultReminderDays {
  if (_defaultReminderDays is EqualUnmodifiableListView) return _defaultReminderDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_defaultReminderDays);
}

@override@JsonKey() final  bool notificationsEnabled;

/// Create a copy of AppSettingsEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsEntityCopyWith<_AppSettingsEntity> get copyWith => __$AppSettingsEntityCopyWithImpl<_AppSettingsEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettingsEntity&&(identical(other.isOnboardingCompleted, isOnboardingCompleted) || other.isOnboardingCompleted == isOnboardingCompleted)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.defaultCurrency, defaultCurrency) || other.defaultCurrency == defaultCurrency)&&const DeepCollectionEquality().equals(other._defaultReminderDays, _defaultReminderDays)&&(identical(other.notificationsEnabled, notificationsEnabled) || other.notificationsEnabled == notificationsEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,isOnboardingCompleted,themeMode,defaultCurrency,const DeepCollectionEquality().hash(_defaultReminderDays),notificationsEnabled);

@override
String toString() {
  return 'AppSettingsEntity(isOnboardingCompleted: $isOnboardingCompleted, themeMode: $themeMode, defaultCurrency: $defaultCurrency, defaultReminderDays: $defaultReminderDays, notificationsEnabled: $notificationsEnabled)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsEntityCopyWith<$Res> implements $AppSettingsEntityCopyWith<$Res> {
  factory _$AppSettingsEntityCopyWith(_AppSettingsEntity value, $Res Function(_AppSettingsEntity) _then) = __$AppSettingsEntityCopyWithImpl;
@override @useResult
$Res call({
 bool isOnboardingCompleted, String themeMode, String defaultCurrency, List<int> defaultReminderDays, bool notificationsEnabled
});




}
/// @nodoc
class __$AppSettingsEntityCopyWithImpl<$Res>
    implements _$AppSettingsEntityCopyWith<$Res> {
  __$AppSettingsEntityCopyWithImpl(this._self, this._then);

  final _AppSettingsEntity _self;
  final $Res Function(_AppSettingsEntity) _then;

/// Create a copy of AppSettingsEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isOnboardingCompleted = null,Object? themeMode = null,Object? defaultCurrency = null,Object? defaultReminderDays = null,Object? notificationsEnabled = null,}) {
  return _then(_AppSettingsEntity(
isOnboardingCompleted: null == isOnboardingCompleted ? _self.isOnboardingCompleted : isOnboardingCompleted // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as String,defaultCurrency: null == defaultCurrency ? _self.defaultCurrency : defaultCurrency // ignore: cast_nullable_to_non_nullable
as String,defaultReminderDays: null == defaultReminderDays ? _self._defaultReminderDays : defaultReminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,notificationsEnabled: null == notificationsEnabled ? _self.notificationsEnabled : notificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
