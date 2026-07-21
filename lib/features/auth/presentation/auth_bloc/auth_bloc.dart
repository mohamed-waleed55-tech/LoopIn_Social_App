import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:loop_in/core/error_handling/network_exceptions.dart';
import 'package:loop_in/core/error_handling/result_state.dart';
import 'package:loop_in/features/auth/domain/auth_usecases/login_usecase.dart';
import 'package:loop_in/features/auth/domain/auth_usecases/register_usecase.dart';
import 'package:loop_in/features/auth/domain/auth_usecases/send_password_reset_email_usecase.dart';
import 'package:loop_in/features/auth/domain/auth_usecases/sign_out_usecase.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_events.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_states.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase _loginUsecase;
  final RegisterUsecase _registerUsecase;
  final SignOutUsecase _signOutUsecase;
  final SendPasswordResetEmailUsecase _sendPasswordResetEmailUsecase;

  AuthBloc({
    required this._loginUsecase,
    required this._registerUsecase,
    required this._signOutUsecase,
    required this._sendPasswordResetEmailUsecase,
  })  : super(const AuthState.initial()) {
    on<SignInRequested>(_onSignInRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<SignOutRequested>(_onSignOutRequested);
    on<SendPasswordResetEmailRequested>(
      _onSendPasswordResetEmailRequested,
    transformer: droppable());
  }

  Future<void> _onSignInRequested(
    SignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loginLoading());

    final result = await _loginUsecase.call(event.email, event.password);

    result.when(
      success: (userEntity) {
        if (userEntity != null) {
          emit(AuthState.loginSuccess(data: userEntity));
        } else {
          emit(AuthState.loginFailure(
            networkException: NetworkExceptions.unexpectedError(),
          ));
        }
      },
      failure: (exception) {
        emit(AuthState.loginFailure(networkException: exception));
      },
    );
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.registerLoading());

    try {
      final result = await _registerUsecase.call(
        email: event.email,
        password: event.password,
        displayName: event.displayName,
        photoURL: event.photoURL,
        phoneNumber: event.phoneNumber,
      );

      result.when(
        success: (userEntity) {
          if (userEntity != null) {
            emit(AuthState.registerSuccess(data: userEntity));
          } else {
            emit(AuthState.registerFailure(
              networkException: NetworkExceptions.unexpectedError(),
            ));
          }
        },
        failure: (exception) {
          emit(AuthState.registerFailure(networkException: exception));
        },
      );
    } catch (e) {
      emit(AuthState.registerFailure(
        networkException: NetworkExceptions.unexpectedError(),
      ));
    }
  }

  Future<void> _onSignOutRequested(
    SignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.signOutLoading());

    final result = await _signOutUsecase.call();

    result.when(
      success: (_) => emit(const AuthState.signedOutSuccess()),
      failure: (exception) =>
          emit(AuthState.signOutFailure(networkException: exception)),
    );
  }

  FutureOr<void> _onSendPasswordResetEmailRequested(
    SendPasswordResetEmailRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.passwordResetEmailLoading());

    final result = await _sendPasswordResetEmailUsecase.call(event.email);

    result.when(
      success: (_) => emit(const AuthState.passwordResetEmailSentSuccess()),
      failure: (exception) => emit(
        AuthState.passwordResetEmailFailure(networkException: exception),
      ),
    );
  }
}