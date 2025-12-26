import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Kullanıcı durumunu dinlemek için stream (Main.dart'ta kullanılacak)
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Google ile Giriş
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // 1. Google Giriş sürecini başlat
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null; // Kullanıcı iptal etti

      // 2. Kimlik doğrulama detaylarını al
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // 3. Firebase için yeni bir kimlik kartı (credential) oluştur
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: null, // google_sign_in 7.x sürümüyle uyumluluk için
        idToken: googleAuth.idToken,
      );

      // 4. Firebase'e giriş yap
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      print("Giriş Hatası: $e");
      return null;
    }
  }

  // Çıkış Yap
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
