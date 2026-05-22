import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
       apiKey: "AIzaSyBFPadu3-8kxmy9Yg9Ce70KzXgJ21UZ1N0",
  authDomain: "lms-dart.firebaseapp.com",
  projectId: "lms-dart",
  storageBucket: "lms-dart.firebasestorage.app",
  messagingSenderId: "327668912359",
  appId: "1:327668912359:web:714c125099c6e68c561242"
    );
  }
}
