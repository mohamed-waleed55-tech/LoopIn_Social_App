import 'package:injectable/injectable.dart';
import 'package:loop_in/core/error_handling/result_state.dart';
import 'package:loop_in/features/auth/data/auth_data_source/auth_remote_data_source.dart';
import 'package:loop_in/features/auth/domain/auth_repo/auth_repo.dart';
import 'package:loop_in/features/auth/data/model/user_model.dart';

@LazySingleton(as: AuthRepo)
class AuthRepoImp implements AuthRepo {
  final RemoteAuthDataSource remoteAuthDataSource;

  AuthRepoImp({
    required this.remoteAuthDataSource,
  });

  @override
  Future<ResultState<UserModel?>> signInWithEmailAndPassword(
    String email,
    String password,
  ) {
    return remoteAuthDataSource.signInWithEmailAndPassword(
      email,
      password,
    );
  }

  @override
  Future<ResultState<UserModel?>> registerWithEmailAndPassword(
    String email,
    String password,
    String displayName,
    String photoURL,
    String phoneNumber,
  ) {
    return remoteAuthDataSource.registerWithEmailAndPassword(
      email,
      password,
      displayName,
      photoURL,
      phoneNumber,
    );
  }

  @override
  Future<ResultState<void>> signOut() {
    return remoteAuthDataSource.signOut();
  }

  @override
  Future<ResultState<void>> sendPasswordResetEmail(
    String email,
  ) {
    return remoteAuthDataSource.sendPasswordResetEmail(email);
  }

  @override
  Future<ResultState<void>> deleteAccount() {
    return remoteAuthDataSource.deleteAccount();
  }
}