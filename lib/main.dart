import 'package:flutter/material.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart'; // [เพิ่ม 1] Import หน้า Profile
import 'models/user_model.dart';      // [เพิ่ม 2] Import Model เพื่อใช้ Cast Type

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form & Navigation Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      
      // กำหนดหน้าเริ่มต้น
      initialRoute: '/login',
      
      // กำหนด Named Routes (สำหรับหน้าที่ไม่ต้องรับ arguments ซับซ้อน)
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
      },
      
      // ใช้สำหรับ routes ที่ต้องรับ arguments
      onGenerateRoute: (settings) {
        // Route สำหรับหน้า Home
        if (settings.name == '/home') {
          final args = settings.arguments;
          return MaterialPageRoute(
            builder: (context) => HomeScreen(user: args),
          );
        }

        // [เพิ่ม 3] Route สำหรับหน้า Profile
        if (settings.name == '/profile') {
          // รับค่า arguments และแปลงเป็น User object
          final args = settings.arguments as User; 
          return MaterialPageRoute(
            builder: (context) => ProfileScreen(user: args),
          );
        }

        return null;
      },
    );
  }
}