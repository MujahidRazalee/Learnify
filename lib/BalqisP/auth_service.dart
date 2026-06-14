import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Sign in with email and password
  Future<UserCredential?> signInWithEmail(String email, String password) async {
    try {
      print('AuthService: Attempting login for $email');
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print('AuthService: Login successful for ${credential.user?.email}');
      return credential;
    } on FirebaseAuthException catch (e) {
      print('AuthService: Firebase Auth Error [${e.code}]: ${e.message}');
      if (e.code == 'operation-not-allowed') {
        print('TIP: Enable Email/Password sign-in in the Firebase Console under Authentication > Sign-in method.');
      }
      rethrow;
    } catch (e) {
      print('AuthService: Unexpected login error: $e');
      rethrow;
    }
  }

  // Register with email - Matching tutorial logic
  Future<UserCredential?> registerWithEmail({
    required String email,
    required String password,
    required String name,
    required String phone,
    required Map<String, dynamic> additionalProfileData,
  }) async {
    try {
      print('AuthService: Attempting registration for $email');
      
      // 1. Create Firebase Auth account
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Save display name to Firebase Auth profile
      await userCredential.user!.updateDisplayName(name);

      // 3. Save all profile fields to Firestore as per tutorial image
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'name': name,
        'email': email,
        'phone': phone,
        'createdAt': FieldValue.serverTimestamp(), // auto date from tutorial
        ...additionalProfileData,
      });

      print('AuthService: Registration and profile creation successful');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('AuthService: Firebase Registration Error [${e.code}]: ${e.message}');
      rethrow;
    } catch (e) {
      print('AuthService: Unexpected registration error: $e');
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    print('AuthService: User signed out');
  }

  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;
}
