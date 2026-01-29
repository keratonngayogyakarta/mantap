import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyD8x6ZTq8lllGSD2P0oIyLf9UNC-CbylCw",
      appId: "1:1019519559396:android:23e0bc7b0b61b7d3ed6ef1",
      messagingSenderId: "1019519559396",
      projectId: "loxfirestore",
      databaseURL: "https://loxfirestore-default-rtdb.firebaseio.com",
      storageBucket: "loxfirestore.firebasestorage.app",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LOX - Sell Your Car',
      initialRoute: AppRoutes.home,
      getPages: AppPages.routes,
      theme: ThemeData(primarySwatch: Colors.purple, useMaterial3: true),
    ); 
  }
}
