import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class SignInRequested extends AuthEvent {
  final String email;
  final String password;

  const SignInRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class RegisterRequested extends AuthEvent {
  final String email;
  final String password;
  final String displayName;
  final String photoURL;
  final String phoneNumber;

  const RegisterRequested({
    required this.email,
    required this.password,
    required this.displayName,
    required this.photoURL,
    required this.phoneNumber,
    
  });

  @override
  List<Object?> get props => [email, password, displayName, photoURL, phoneNumber ];
}

class SignOutRequested extends AuthEvent {
  const SignOutRequested();

  @override
  List<Object?> get props => [];

}

class SendPasswordResetEmailRequested extends AuthEvent {
  final String email;

  const SendPasswordResetEmailRequested({required this.email});

  @override
  List<Object?> get props => [email];
}

class AuthResetEvent extends AuthEvent {
  const AuthResetEvent();

  @override
  List<Object?> get props => [];
}