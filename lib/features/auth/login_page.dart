import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../core/services/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  void _handleGoogleSignIn() async {
    setState(() => _isLoading = true);

    final userCredential = await _authService.signInWithGoogle();

    // Not: Yönlendirme işlemi main.dart içindeki StreamBuilder ile otomatik yapılacak.
    // Ancak hata olursa burada gösterebiliriz.

    if (mounted) {
      setState(() => _isLoading = false);
      if (userCredential == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Giriş başarısız veya iptal edildi.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo veya Başlık Alanı
              const Icon(Icons.language, size: 80, color: Colors.deepPurple),
              const SizedBox(height: 20),
              const Text(
                'Almanca Öğren',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Başlamak için giriş yapın',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 50),

              // Giriş Butonu
              _isLoading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        // Windows'ta Google Sign-In henüz resmi olarak desteklenmiyor
                        onPressed: () {
                          if (!kIsWeb &&
                              defaultTargetPlatform == TargetPlatform.windows) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Google Girişi şu an Windows platformunda desteklenmemektedir.',
                                ),
                              ),
                            );
                          } else {
                            _handleGoogleSignIn();
                          }
                        },
                        icon: const Icon(
                          Icons.login,
                        ), // Gerçek projede Google logosu kullanılır
                        label: const Text(
                          'Google ile Devam Et',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black87,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(
                              color: Colors.grey,
                              width: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
