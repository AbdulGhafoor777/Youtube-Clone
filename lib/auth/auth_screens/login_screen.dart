import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube/auth/auth_service.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 25, top: 20),
              child: Image.asset(
                'assets/images/youtube-signin.jpg',
                height: 150,
                width: 150,
              ),
            ),
            Text(
              'Welcome To YouTube',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            const Spacer(),

            Padding(
              padding: const EdgeInsets.only(bottom: 55),
              child: GestureDetector(
                onTap: () async {
                  await ref.read(authServiceProvider).signInWithGoogle();
                  print('this is User Data:');
                },
                child: Image.asset(
                  'assets/images/signinwithgoogle.png',
                  height: 60,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
