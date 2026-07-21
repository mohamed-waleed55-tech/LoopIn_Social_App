import 'package:firebase_auth/firebase_auth.dart';
import 'package:loop_in/features/auth/data/model/user_model.dart';
import 'package:loop_in/core/services/firestore_service.dart';

class AuthService{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestoreService = FirestoreService();
  User? get currentUser => _auth.currentUser;
  String? get currentUserId => _auth.currentUser?.uid;
  Stream<User?> get authStateChanges => _auth.authStateChanges();
  Future<UserModel>signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      if (user != null) {
        await _firestoreService.updateUserOnlineStatus(user.uid, true); 
        UserModel userModel = await _firestoreService.getUserData(user.uid);
        return userModel;
      } else {
        throw Exception('User not found');
      }
    } catch (e) {
      throw Exception('Failed to sign in: $e');
    }
  }
  Future<void> signOut() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestoreService.updateUserOnlineStatus(user.uid, false);
        await _firestoreService.updateUserOnlineStatus(user.uid, false); 
      }
      await _auth.signOut();
    } catch (e) {
      throw Exception('Failed to sign out: $e');
    }
  }
  Future<UserModel?>registerWithEmailAndPassword(String email, String password, String displayName,String photoURL,) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      if (user != null) {
        // Create a new user document in Firestore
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
        return newUser;
      } else {
        throw Exception('User not found');
      }
    } catch (e) {
      throw Exception('Failed to register: $e');
    }
  }
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw Exception('Failed to send password reset email: $e');
    }
  }
  Future<void> deleteAccount() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestoreService.deleteUser(user.uid);
        await user.delete();
      } else {
        throw Exception('No user is currently signed in.');
      }
    } catch (e) {
      throw Exception('Failed to delete account: $e');
    }
  }

}