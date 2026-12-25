import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AppUser {
  final String uid;
  final String nama;
  final String email;

  const AppUser({required this.uid, required this.nama, required this.email});
}

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth;
  final FirebaseFirestore _db;
  StreamSubscription<User?>? _sub;

  AppUser? _user;
  bool _initialized = false;
  bool _busy = false;
  String? _error;

  AuthProvider(this._auth, this._db) {
    _sub = _auth.authStateChanges().listen(_onAuthChanged);
  }

  AppUser? get user => _user;
  bool get initialized => _initialized;
  bool get busy => _busy;
  bool get isLoggedIn => _user != null;
  String? get error => _error;

  Future<void> _onAuthChanged(User? firebaseUser) async {
    if (firebaseUser == null) {
      _user = null;
      _initialized = true;
      notifyListeners();
      return;
    }

    String nama = firebaseUser.displayName ?? '';
    if (nama.trim().isEmpty) {
      try {
        final doc = await _db.collection('users').doc(firebaseUser.uid).get();
        nama = (doc.data()?['nama'] as String?) ?? '';
      } catch (_) {
        // Abaikan; pakai fallback di bawah.
      }
    }
    if (nama.trim().isEmpty) {
      nama = firebaseUser.email?.split('@').first ?? 'Penikmat Kopi';
    }

    _user = AppUser(
      uid: firebaseUser.uid,
      nama: nama,
      email: firebaseUser.email ?? '',
    );
    _initialized = true;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return true;
    } on FirebaseAuthException catch (e) {
      _error = pesanError(e);
      return false;
    } catch (_) {
      _error = 'Terjadi kesalahan. Periksa koneksi internet Anda lalu coba lagi.';
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<bool> signUp({
    required String nama,
    required String email,
    required String password,
  }) async {
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final firebaseUser = credential.user;
      if (firebaseUser != null) {
        final String namaBersih = nama.trim();
        final String emailBersih = email.trim();
        await firebaseUser.updateDisplayName(namaBersih);
        // Perbarui profil langsung agar layar berikutnya (checkout) memakai
        // nama lengkap, bukan potongan email dari listener authStateChanges.
        _user = AppUser(
          uid: firebaseUser.uid,
          nama: namaBersih,
          email: firebaseUser.email ?? emailBersih,
        );
        notifyListeners();
        try {
          await _db.collection('users').doc(firebaseUser.uid).set({
            'nama': namaBersih,
            'email': emailBersih,
            'role': 'customer',
            'createdAt': FieldValue.serverTimestamp(),
          });
        } catch (_) {
          // Profil tetap bisa dibuat ulang saat login berikutnya.
        }
      }
      return true;
    } on FirebaseAuthException catch (e) {
      _error = pesanError(e);
      return false;
    } catch (_) {
      _error = 'Terjadi kesalahan. Periksa koneksi internet Anda lalu coba lagi.';
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  void clearError() {
    if (_error != null) {
      _error = null;
      notifyListeners();
    }
  }

  static String pesanError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'Email sudah terdaftar. Silakan masuk dengan email tersebut.';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'weak-password':
        return 'Kata sandi terlalu lemah. Gunakan minimal 6 karakter.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email atau kata sandi salah.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi beberapa saat lagi.';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet. Periksa jaringan Anda lalu coba lagi.';
      case 'user-disabled':
        return 'Akun ini telah dinonaktifkan.';
      case 'operation-not-allowed':
        return 'Metode masuk Email/Kata Sandi belum diaktifkan di Firebase.';
      case 'missing-password':
        return 'Kata sandi wajib diisi.';
      default:
        return e.message ?? 'Gagal memproses permintaan. Silakan coba lagi.';
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
