import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:loop_in/core/error_handling/network_exceptions.dart';
import 'package:loop_in/core/error_handling/result_state.dart';
import 'package:loop_in/features/auth/data/model/user_model.dart';
import 'package:loop_in/core/services/firestore_service.dart';
import 'package:loop_in/features/auth/data/auth_data_source/auth_remote_data_source.dart';

@LazySingleton(as: RemoteAuthDataSource)
class RemoteAuthDataSourceImpl implements RemoteAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestoreService = FirestoreService();
  
  User? get currentUser => _auth.currentUser;
  String? get currentUserId => _auth.currentUser?.uid;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  @override
  Future<ResultState<UserModel?>> signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      if (user != null) {
        await _firestoreService.updateUserOnlineStatus(user.uid, true); 
        UserModel userModel = await _firestoreService.getUserData(user.uid);
        return ResultState.success(userModel);
      } else {
        return const ResultState.failure(NetworkExceptions.unexpectedError());
      }
    } catch (e) {
    
      return ResultState.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ResultState<void>> signOut() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestoreService.updateUserOnlineStatus(user.uid, false); 
      }
      await _auth.signOut();
      return const ResultState.success(null);
    } catch (e) {
      return ResultState.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ResultState<UserModel?>> registerWithEmailAndPassword(
    String email, 
    String password, 
    String displayName, 
    String photoURL,
    String phoneNumber,
  ) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      if (user != null) {
        UserModel newUser = UserModel(
          uid: user.uid,
          email: email,
          displayName: displayName,
          photoURL: photoURL,
          lastSeen: DateTime.now(),
          isOnline: true,
          createdAt: DateTime.now(),
        );
        await _firestoreService.createUser(newUser);
        return ResultState.success(newUser);
      } else {
        return const ResultState.failure(NetworkExceptions.unexpectedError());
      }
    } catch (e) {
      return ResultState.failure(NetworkExceptions.getDioException(e));
    }
  }
@override
Future<ResultState<void>> sendPasswordResetEmail(String email) async {
  try {
    final cleanEmail = email.trim();
    
    final bool isEmailExistsResult = await _firestoreService.checkEmailExists(cleanEmail);

    if (!isEmailExistsResult) {
      return const ResultState.failure(
        NetworkExceptions.defaultError(
          'No account found with this email address. Please check and try again.',
        ),
      );
    }

    await _auth.sendPasswordResetEmail(email: cleanEmail);
    return const ResultState.success(null);

  } catch (e) {
    return ResultState.failure(NetworkExceptions.getDioException(e));
  }
}

  @override
  Future<ResultState<void>> deleteAccount() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestoreService.deleteUser(user.uid);
        await user.delete();
        return const ResultState.success(null); 
      } else {
        return const ResultState.failure(NetworkExceptions.unexpectedError());
      }
    } catch (e) {
      return ResultState.failure(NetworkExceptions.getDioException(e));
    }
  }
}