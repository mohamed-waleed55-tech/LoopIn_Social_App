import 'package:loop_in/core/error_handling/result_state.dart';
import 'package:loop_in/features/auth/data/model/user_model.dart';
abstract class RemoteAuthDataSource {
  Future<ResultState<UserModel?>> signInWithEmailAndPassword(String email, String password);
  Future<ResultState<void>> signOut();
  Future<ResultState<UserModel?>> registerWithEmailAndPassword(String email, String password, String displayName,String photoURL,String phoneNumber,);
  Future<ResultState<void>> sendPasswordResetEmail(String email);
  Future<ResultState<void>> deleteAccount();
}