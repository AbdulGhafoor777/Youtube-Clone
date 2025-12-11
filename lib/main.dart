import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube/auth/auth_screens/login_screen.dart';
import 'package:youtube/view/screens/channel_setting_screen.dart';
import 'package:youtube/view/screens/my_channer_screen.dart';
import 'package:youtube/view/screens/username_page.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return LoginScreen();
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: Colors.green),
              ),
            );
          }

          final user = FirebaseAuth.instance.currentUser;
          if (user == null) {
            return LoginScreen(); // fallback
          }
          return StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(FirebaseAuth.instance.currentUser!.uid)
                .snapshots(),
            builder: (ctx, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(color: Colors.green),
                  ),
                );
              }

              // If user document DOES NOT EXIST → Go to UsernamePage
              if (!snap.hasData || !snap.data!.exists) {
                final user = FirebaseAuth.instance.currentUser!;
                return UsernamePage(
                  displayName: user.displayName ?? '',
                  email: user.email ?? '',
                  profilePic: user.photoURL ?? '',
                );
              }
              return ChannelSettingScreen();
            },
          );
        },
      ),
    );
  }
}
