import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _loading = false;
  String? _error;

  bool get loading => _loading;
  String? get error => _error;
  User? get user => _auth.currentUser;

  Future<bool> signIn(String email, String password) => _run(() =>
      _auth.signInWithEmailAndPassword(email: email, password: password));

  Future<bool> register(String email, String password) => _run(() =>
      _auth.createUserWithEmailAndPassword(email: email, password: password));

  Future<void> signOut() async {
    await _auth.signOut();
    notifyListeners();
  }

  Future<bool> _run(Future<dynamic> Function() action) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on FirebaseAuthException catch (e) {
      _error = e.message;
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}