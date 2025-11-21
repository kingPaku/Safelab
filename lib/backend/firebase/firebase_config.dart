import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDL-9fJ9wdkYU4g8zJowvLqjjzDpY3e3qA",
            authDomain: "safalab-15b7s9.firebaseapp.com",
            projectId: "safalab-15b7s9",
            storageBucket: "safalab-15b7s9.firebasestorage.app",
            messagingSenderId: "980791328674",
            appId: "1:980791328674:web:5b7b516f3430c95585fcfb"));
  } else {
    final platform = defaultTargetPlatform;
    final isMobile = platform == TargetPlatform.android || platform == TargetPlatform.iOS;
    if (isMobile) {
      await Firebase.initializeApp();
    } else {
      debugPrint('Firebase init skipped: unsupported platform ' + platform.toString());
    }
  }
}
