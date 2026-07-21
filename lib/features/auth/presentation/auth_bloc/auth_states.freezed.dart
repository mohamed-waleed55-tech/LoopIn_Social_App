// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState<$T>()';
}


}

/// @nodoc
class $AuthStateCopyWith<T,$Res>  {
$AuthStateCopyWith(AuthState<T> _, $Res Function(AuthState<T>) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns<T> on AuthState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AuthInitial<T> value)?  initial,TResult Function( LoginLoading<T> value)?  loginLoading,TResult Function( LoginSuccess<T> value)?  loginSuccess,TResult Function( LoginFailure<T> value)?  loginFailure,TResult Function( RegisterLoading<T> value)?  registerLoading,TResult Function( RegistereSuccess<T> value)?  registerSuccess,TResult Function( RegisterFailure<T> value)?  registerFailure,TResult Function( PasswordResetEmailSending<T> value)?  passwordResetEmailLoading,TResult Function( PasswordResetEmailSentSuccess<T> value)?  passwordResetEmailSentSuccess,TResult Function( PasswordResetEmailFailure<T> value)?  passwordResetEmailFailure,TResult Function( SignOutLoading<T> value)?  signOutLoading,TResult Function( SignedOutSuccess<T> value)?  signedOutSuccess,TResult Function( SignedOutFailure<T> value)?  signOutFailure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AuthInitial() when initial != null:
return initial(_that);case LoginLoading() when loginLoading != null:
return loginLoading(_that);case LoginSuccess() when loginSuccess != null:
return loginSuccess(_that);case LoginFailure() when loginFailure != null:
return loginFailure(_that);case RegisterLoading() when registerLoading != null:
return registerLoading(_that);case RegistereSuccess() when registerSuccess != null:
return registerSuccess(_that);case RegisterFailure() when registerFailure != null:
return registerFailure(_that);case PasswordResetEmailSending() when passwordResetEmailLoading != null:
return passwordResetEmailLoading(_that);case PasswordResetEmailSentSuccess() when passwordResetEmailSentSuccess != null:
return passwordResetEmailSentSuccess(_that);case PasswordResetEmailFailure() when passwordResetEmailFailure != null:
return passwordResetEmailFailure(_that);case SignOutLoading() when signOutLoading != null:
return signOutLoading(_that);case SignedOutSuccess() when signedOutSuccess != null:
return signedOutSuccess(_that);case SignedOutFailure() when signOutFailure != null:
return signOutFailure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AuthInitial<T> value)  initial,required TResult Function( LoginLoading<T> value)  loginLoading,required TResult Function( LoginSuccess<T> value)  loginSuccess,required TResult Function( LoginFailure<T> value)  loginFailure,required TResult Function( RegisterLoading<T> value)  registerLoading,required TResult Function( RegistereSuccess<T> value)  registerSuccess,required TResult Function( RegisterFailure<T> value)  registerFailure,required TResult Function( PasswordResetEmailSending<T> value)  passwordResetEmailLoading,required TResult Function( PasswordResetEmailSentSuccess<T> value)  passwordResetEmailSentSuccess,required TResult Function( PasswordResetEmailFailure<T> value)  passwordResetEmailFailure,required TResult Function( SignOutLoading<T> value)  signOutLoading,required TResult Function( SignedOutSuccess<T> value)  signedOutSuccess,required TResult Function( SignedOutFailure<T> value)  signOutFailure,}){
final _that = this;
switch (_that) {
case AuthInitial():
return initial(_that);case LoginLoading():
return loginLoading(_that);case LoginSuccess():
return loginSuccess(_that);case LoginFailure():
return loginFailure(_that);case RegisterLoading():
return registerLoading(_that);case RegistereSuccess():
return registerSuccess(_that);case RegisterFailure():
return registerFailure(_that);case PasswordResetEmailSending():
return passwordResetEmailLoading(_that);case PasswordResetEmailSentSuccess():
return passwordResetEmailSentSuccess(_that);case PasswordResetEmailFailure():
return passwordResetEmailFailure(_that);case SignOutLoading():
return signOutLoading(_that);case SignedOutSuccess():
return signedOutSuccess(_that);case SignedOutFailure():
return signOutFailure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AuthInitial<T> value)?  initial,TResult? Function( LoginLoading<T> value)?  loginLoading,TResult? Function( LoginSuccess<T> value)?  loginSuccess,TResult? Function( LoginFailure<T> value)?  loginFailure,TResult? Function( RegisterLoading<T> value)?  registerLoading,TResult? Function( RegistereSuccess<T> value)?  registerSuccess,TResult? Function( RegisterFailure<T> value)?  registerFailure,TResult? Function( PasswordResetEmailSending<T> value)?  passwordResetEmailLoading,TResult? Function( PasswordResetEmailSentSuccess<T> value)?  passwordResetEmailSentSuccess,TResult? Function( PasswordResetEmailFailure<T> value)?  passwordResetEmailFailure,TResult? Function( SignOutLoading<T> value)?  signOutLoading,TResult? Function( SignedOutSuccess<T> value)?  signedOutSuccess,TResult? Function( SignedOutFailure<T> value)?  signOutFailure,}){
final _that = this;
switch (_that) {
case AuthInitial() when initial != null:
return initial(_that);case LoginLoading() when loginLoading != null:
return loginLoading(_that);case LoginSuccess() when loginSuccess != null:
return loginSuccess(_that);case LoginFailure() when loginFailure != null:
return loginFailure(_that);case RegisterLoading() when registerLoading != null:
return registerLoading(_that);case RegistereSuccess() when registerSuccess != null:
return registerSuccess(_that);case RegisterFailure() when registerFailure != null:
return registerFailure(_that);case PasswordResetEmailSending() when passwordResetEmailLoading != null:
return passwordResetEmailLoading(_that);case PasswordResetEmailSentSuccess() when passwordResetEmailSentSuccess != null:
return passwordResetEmailSentSuccess(_that);case PasswordResetEmailFailure() when passwordResetEmailFailure != null:
return passwordResetEmailFailure(_that);case SignOutLoading() when signOutLoading != null:
return signOutLoading(_that);case SignedOutSuccess() when signedOutSuccess != null:
return signedOutSuccess(_that);case SignedOutFailure() when signOutFailure != null:
return signOutFailure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loginLoading,TResult Function( T data)?  loginSuccess,TResult Function( NetworkExceptions networkException)?  loginFailure,TResult Function()?  registerLoading,TResult Function( T data)?  registerSuccess,TResult Function( NetworkExceptions networkException)?  registerFailure,TResult Function()?  passwordResetEmailLoading,TResult Function()?  passwordResetEmailSentSuccess,TResult Function( NetworkExceptions networkException)?  passwordResetEmailFailure,TResult Function()?  signOutLoading,TResult Function()?  signedOutSuccess,TResult Function( NetworkExceptions networkException)?  signOutFailure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AuthInitial() when initial != null:
return initial();case LoginLoading() when loginLoading != null:
return loginLoading();case LoginSuccess() when loginSuccess != null:
return loginSuccess(_that.data);case LoginFailure() when loginFailure != null:
return loginFailure(_that.networkException);case RegisterLoading() when registerLoading != null:
return registerLoading();case RegistereSuccess() when registerSuccess != null:
return registerSuccess(_that.data);case RegisterFailure() when registerFailure != null:
return registerFailure(_that.networkException);case PasswordResetEmailSending() when passwordResetEmailLoading != null:
return passwordResetEmailLoading();case PasswordResetEmailSentSuccess() when passwordResetEmailSentSuccess != null:
return passwordResetEmailSentSuccess();case PasswordResetEmailFailure() when passwordResetEmailFailure != null:
return passwordResetEmailFailure(_that.networkException);case SignOutLoading() when signOutLoading != null:
return signOutLoading();case SignedOutSuccess() when signedOutSuccess != null:
return signedOutSuccess();case SignedOutFailure() when signOutFailure != null:
return signOutFailure(_that.networkException);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loginLoading,required TResult Function( T data)  loginSuccess,required TResult Function( NetworkExceptions networkException)  loginFailure,required TResult Function()  registerLoading,required TResult Function( T data)  registerSuccess,required TResult Function( NetworkExceptions networkException)  registerFailure,required TResult Function()  passwordResetEmailLoading,required TResult Function()  passwordResetEmailSentSuccess,required TResult Function( NetworkExceptions networkException)  passwordResetEmailFailure,required TResult Function()  signOutLoading,required TResult Function()  signedOutSuccess,required TResult Function( NetworkExceptions networkException)  signOutFailure,}) {final _that = this;
switch (_that) {
case AuthInitial():
return initial();case LoginLoading():
return loginLoading();case LoginSuccess():
return loginSuccess(_that.data);case LoginFailure():
return loginFailure(_that.networkException);case RegisterLoading():
return registerLoading();case RegistereSuccess():
return registerSuccess(_that.data);case RegisterFailure():
return registerFailure(_that.networkException);case PasswordResetEmailSending():
return passwordResetEmailLoading();case PasswordResetEmailSentSuccess():
return passwordResetEmailSentSuccess();case PasswordResetEmailFailure():
return passwordResetEmailFailure(_that.networkException);case SignOutLoading():
return signOutLoading();case SignedOutSuccess():
return signedOutSuccess();case SignedOutFailure():
return signOutFailure(_that.networkException);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loginLoading,TResult? Function( T data)?  loginSuccess,TResult? Function( NetworkExceptions networkException)?  loginFailure,TResult? Function()?  registerLoading,TResult? Function( T data)?  registerSuccess,TResult? Function( NetworkExceptions networkException)?  registerFailure,TResult? Function()?  passwordResetEmailLoading,TResult? Function()?  passwordResetEmailSentSuccess,TResult? Function( NetworkExceptions networkException)?  passwordResetEmailFailure,TResult? Function()?  signOutLoading,TResult? Function()?  signedOutSuccess,TResult? Function( NetworkExceptions networkException)?  signOutFailure,}) {final _that = this;
switch (_that) {
case AuthInitial() when initial != null:
return initial();case LoginLoading() when loginLoading != null:
return loginLoading();case LoginSuccess() when loginSuccess != null:
return loginSuccess(_that.data);case LoginFailure() when loginFailure != null:
return loginFailure(_that.networkException);case RegisterLoading() when registerLoading != null:
return registerLoading();case RegistereSuccess() when registerSuccess != null:
return registerSuccess(_that.data);case RegisterFailure() when registerFailure != null:
return registerFailure(_that.networkException);case PasswordResetEmailSending() when passwordResetEmailLoading != null:
return passwordResetEmailLoading();case PasswordResetEmailSentSuccess() when passwordResetEmailSentSuccess != null:
return passwordResetEmailSentSuccess();case PasswordResetEmailFailure() when passwordResetEmailFailure != null:
return passwordResetEmailFailure(_that.networkException);case SignOutLoading() when signOutLoading != null:
return signOutLoading();case SignedOutSuccess() when signedOutSuccess != null:
return signedOutSuccess();case SignedOutFailure() when signOutFailure != null:
return signOutFailure(_that.networkException);case _:
  return null;

}
}

}

/// @nodoc


class AuthInitial<T> implements AuthState<T> {
  const AuthInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthInitial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState<$T>.initial()';
}


}




/// @nodoc


class LoginLoading<T> implements AuthState<T> {
  const LoginLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState<$T>.loginLoading()';
}


}




/// @nodoc


class LoginSuccess<T> implements AuthState<T> {
  const LoginSuccess({required this.data});
  

 final  T data;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginSuccessCopyWith<T, LoginSuccess<T>> get copyWith => _$LoginSuccessCopyWithImpl<T, LoginSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AuthState<$T>.loginSuccess(data: $data)';
}


}

/// @nodoc
abstract mixin class $LoginSuccessCopyWith<T,$Res> implements $AuthStateCopyWith<T, $Res> {
  factory $LoginSuccessCopyWith(LoginSuccess<T> value, $Res Function(LoginSuccess<T>) _then) = _$LoginSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$LoginSuccessCopyWithImpl<T,$Res>
    implements $LoginSuccessCopyWith<T, $Res> {
  _$LoginSuccessCopyWithImpl(this._self, this._then);

  final LoginSuccess<T> _self;
  final $Res Function(LoginSuccess<T>) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(LoginSuccess<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class LoginFailure<T> implements AuthState<T> {
  const LoginFailure({required this.networkException});
  

 final  NetworkExceptions networkException;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginFailureCopyWith<T, LoginFailure<T>> get copyWith => _$LoginFailureCopyWithImpl<T, LoginFailure<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginFailure<T>&&(identical(other.networkException, networkException) || other.networkException == networkException));
}


@override
int get hashCode => Object.hash(runtimeType,networkException);

@override
String toString() {
  return 'AuthState<$T>.loginFailure(networkException: $networkException)';
}


}

/// @nodoc
abstract mixin class $LoginFailureCopyWith<T,$Res> implements $AuthStateCopyWith<T, $Res> {
  factory $LoginFailureCopyWith(LoginFailure<T> value, $Res Function(LoginFailure<T>) _then) = _$LoginFailureCopyWithImpl;
@useResult
$Res call({
 NetworkExceptions networkException
});


$NetworkExceptionsCopyWith<$Res> get networkException;

}
/// @nodoc
class _$LoginFailureCopyWithImpl<T,$Res>
    implements $LoginFailureCopyWith<T, $Res> {
  _$LoginFailureCopyWithImpl(this._self, this._then);

  final LoginFailure<T> _self;
  final $Res Function(LoginFailure<T>) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? networkException = null,}) {
  return _then(LoginFailure<T>(
networkException: null == networkException ? _self.networkException : networkException // ignore: cast_nullable_to_non_nullable
as NetworkExceptions,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkExceptionsCopyWith<$Res> get networkException {
  
  return $NetworkExceptionsCopyWith<$Res>(_self.networkException, (value) {
    return _then(_self.copyWith(networkException: value));
  });
}
}

/// @nodoc


class RegisterLoading<T> implements AuthState<T> {
  const RegisterLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState<$T>.registerLoading()';
}


}




/// @nodoc


class RegistereSuccess<T> implements AuthState<T> {
  const RegistereSuccess({required this.data});
  

 final  T data;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegistereSuccessCopyWith<T, RegistereSuccess<T>> get copyWith => _$RegistereSuccessCopyWithImpl<T, RegistereSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegistereSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AuthState<$T>.registerSuccess(data: $data)';
}


}

/// @nodoc
abstract mixin class $RegistereSuccessCopyWith<T,$Res> implements $AuthStateCopyWith<T, $Res> {
  factory $RegistereSuccessCopyWith(RegistereSuccess<T> value, $Res Function(RegistereSuccess<T>) _then) = _$RegistereSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$RegistereSuccessCopyWithImpl<T,$Res>
    implements $RegistereSuccessCopyWith<T, $Res> {
  _$RegistereSuccessCopyWithImpl(this._self, this._then);

  final RegistereSuccess<T> _self;
  final $Res Function(RegistereSuccess<T>) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(RegistereSuccess<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class RegisterFailure<T> implements AuthState<T> {
  const RegisterFailure({required this.networkException});
  

 final  NetworkExceptions networkException;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterFailureCopyWith<T, RegisterFailure<T>> get copyWith => _$RegisterFailureCopyWithImpl<T, RegisterFailure<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterFailure<T>&&(identical(other.networkException, networkException) || other.networkException == networkException));
}


@override
int get hashCode => Object.hash(runtimeType,networkException);

@override
String toString() {
  return 'AuthState<$T>.registerFailure(networkException: $networkException)';
}


}

/// @nodoc
abstract mixin class $RegisterFailureCopyWith<T,$Res> implements $AuthStateCopyWith<T, $Res> {
  factory $RegisterFailureCopyWith(RegisterFailure<T> value, $Res Function(RegisterFailure<T>) _then) = _$RegisterFailureCopyWithImpl;
@useResult
$Res call({
 NetworkExceptions networkException
});


$NetworkExceptionsCopyWith<$Res> get networkException;

}
/// @nodoc
class _$RegisterFailureCopyWithImpl<T,$Res>
    implements $RegisterFailureCopyWith<T, $Res> {
  _$RegisterFailureCopyWithImpl(this._self, this._then);

  final RegisterFailure<T> _self;
  final $Res Function(RegisterFailure<T>) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? networkException = null,}) {
  return _then(RegisterFailure<T>(
networkException: null == networkException ? _self.networkException : networkException // ignore: cast_nullable_to_non_nullable
as NetworkExceptions,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkExceptionsCopyWith<$Res> get networkException {
  
  return $NetworkExceptionsCopyWith<$Res>(_self.networkException, (value) {
    return _then(_self.copyWith(networkException: value));
  });
}
}

/// @nodoc


class PasswordResetEmailSending<T> implements AuthState<T> {
  const PasswordResetEmailSending();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordResetEmailSending<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState<$T>.passwordResetEmailLoading()';
}


}




/// @nodoc


class PasswordResetEmailSentSuccess<T> implements AuthState<T> {
  const PasswordResetEmailSentSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordResetEmailSentSuccess<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState<$T>.passwordResetEmailSentSuccess()';
}


}




/// @nodoc


class PasswordResetEmailFailure<T> implements AuthState<T> {
  const PasswordResetEmailFailure({required this.networkException});
  

 final  NetworkExceptions networkException;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordResetEmailFailureCopyWith<T, PasswordResetEmailFailure<T>> get copyWith => _$PasswordResetEmailFailureCopyWithImpl<T, PasswordResetEmailFailure<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordResetEmailFailure<T>&&(identical(other.networkException, networkException) || other.networkException == networkException));
}


@override
int get hashCode => Object.hash(runtimeType,networkException);

@override
String toString() {
  return 'AuthState<$T>.passwordResetEmailFailure(networkException: $networkException)';
}


}

/// @nodoc
abstract mixin class $PasswordResetEmailFailureCopyWith<T,$Res> implements $AuthStateCopyWith<T, $Res> {
  factory $PasswordResetEmailFailureCopyWith(PasswordResetEmailFailure<T> value, $Res Function(PasswordResetEmailFailure<T>) _then) = _$PasswordResetEmailFailureCopyWithImpl;
@useResult
$Res call({
 NetworkExceptions networkException
});


$NetworkExceptionsCopyWith<$Res> get networkException;

}
/// @nodoc
class _$PasswordResetEmailFailureCopyWithImpl<T,$Res>
    implements $PasswordResetEmailFailureCopyWith<T, $Res> {
  _$PasswordResetEmailFailureCopyWithImpl(this._self, this._then);

  final PasswordResetEmailFailure<T> _self;
  final $Res Function(PasswordResetEmailFailure<T>) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? networkException = null,}) {
  return _then(PasswordResetEmailFailure<T>(
networkException: null == networkException ? _self.networkException : networkException // ignore: cast_nullable_to_non_nullable
as NetworkExceptions,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkExceptionsCopyWith<$Res> get networkException {
  
  return $NetworkExceptionsCopyWith<$Res>(_self.networkException, (value) {
    return _then(_self.copyWith(networkException: value));
  });
}
}

/// @nodoc


class SignOutLoading<T> implements AuthState<T> {
  const SignOutLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignOutLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState<$T>.signOutLoading()';
}


}




/// @nodoc


class SignedOutSuccess<T> implements AuthState<T> {
  const SignedOutSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignedOutSuccess<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState<$T>.signedOutSuccess()';
}


}




/// @nodoc


class SignedOutFailure<T> implements AuthState<T> {
  const SignedOutFailure({required this.networkException});
  

 final  NetworkExceptions networkException;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignedOutFailureCopyWith<T, SignedOutFailure<T>> get copyWith => _$SignedOutFailureCopyWithImpl<T, SignedOutFailure<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignedOutFailure<T>&&(identical(other.networkException, networkException) || other.networkException == networkException));
}


@override
int get hashCode => Object.hash(runtimeType,networkException);

@override
String toString() {
  return 'AuthState<$T>.signOutFailure(networkException: $networkException)';
}


}

/// @nodoc
abstract mixin class $SignedOutFailureCopyWith<T,$Res> implements $AuthStateCopyWith<T, $Res> {
  factory $SignedOutFailureCopyWith(SignedOutFailure<T> value, $Res Function(SignedOutFailure<T>) _then) = _$SignedOutFailureCopyWithImpl;
@useResult
$Res call({
 NetworkExceptions networkException
});


$NetworkExceptionsCopyWith<$Res> get networkException;

}
/// @nodoc
class _$SignedOutFailureCopyWithImpl<T,$Res>
    implements $SignedOutFailureCopyWith<T, $Res> {
  _$SignedOutFailureCopyWithImpl(this._self, this._then);

  final SignedOutFailure<T> _self;
  final $Res Function(SignedOutFailure<T>) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? networkException = null,}) {
  return _then(SignedOutFailure<T>(
networkException: null == networkException ? _self.networkException : networkException // ignore: cast_nullable_to_non_nullable
as NetworkExceptions,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkExceptionsCopyWith<$Res> get networkException {
  
  return $NetworkExceptionsCopyWith<$Res>(_self.networkException, (value) {
    return _then(_self.copyWith(networkException: value));
  });
}
}

// dart format on
