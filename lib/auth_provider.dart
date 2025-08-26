import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

class AuthProviders extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn(); //

  User? get user => _auth.currentUser;

  List<String> _searchHistory = [];

  List<String> get searchHistory => _searchHistory;

  void addSearchHistory(String term) {
    if (term.isNotEmpty && !_searchHistory.contains(term)) {
      _searchHistory.add(term);
      notifyListeners();
    }
  }

  void clearSearchHistory() {
    _searchHistory.clear();
    notifyListeners();
  }

  // Signup function
  Future<String?> signUp(String name, String email, String password) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Firestore में user data add करो
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'name': name,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });

      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Login function
  Future<String?> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      // final GoogleSignInAccount? googleUser = await _googleSignIn().signIn();
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // User cancelled
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);

      // final userCredential =
      // await _auth.signInWithCredential(credential);

      final user = userCredential.user;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'name': user.displayName ?? '',
          'email': user.email ?? '',
          'photoUrl': user.photoURL ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      notifyListeners();
      return userCredential;

    } catch (e) {
      debugPrint('Google Sign-In error: $e');
      return null;
    }
  }




  // Logout function
  Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
    notifyListeners();
  }

  // Firestore से यूजर data fetch करना
  Future<Map<String, dynamic>?> getUserData() async {
    if (_auth.currentUser == null) return null;

    final doc =
    await _firestore.collection('users').doc(_auth.currentUser!.uid).get();
    if (doc.exists) {
      print("User data fetched: ${doc.data()}");
      return doc.data();
    }
    return null;
  }
}
