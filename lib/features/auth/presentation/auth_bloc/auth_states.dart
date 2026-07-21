import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loop_in/core/error_handling/network_exceptions.dart';

part 'auth_states.freezed.dart'; 

@freezed
sealed class AuthState<T> with _$AuthState<T> {
  const factory AuthState.initial() = AuthInitial<T>;

  //login states
  const factory AuthState.loginLoading() = LoginLoading<T>;
  const factory AuthState.loginSuccess({required T data}) =LoginSuccess<T>;
  const factory AuthState.loginFailure({required NetworkExceptions networkException}) = LoginFailure<T>;

  //register states
  const factory AuthState.registerLoading() = RegisterLoading<T>;
  const factory AuthState.registerSuccess({required T data}) = RegistereSuccess<T>;
  const factory AuthState.registerFailure({required NetworkExceptions networkException}) = RegisterFailure<T>;

  //password reset states
   const factory AuthState.passwordResetEmailLoading() = PasswordResetEmailSending<T>;
  const factory AuthState.passwordResetEmailSentSuccess() = PasswordResetEmailSentSuccess<T>;
  const factory AuthState.passwordResetEmailFailure({required NetworkExceptions networkException}) = PasswordResetEmailFailure<T>;

  //sign out states
  const factory AuthState.signOutLoading() = SignOutLoading<T>;
  const factory AuthState.signedOutSuccess() = SignedOutSuccess<T>;
  const factory AuthState.signOutFailure({required NetworkExceptions networkException}) = SignedOutFailure<T>;
}