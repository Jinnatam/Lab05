import 'package:flutter/material.dart';
import '../models/user_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  
  bool _rememberMe = false;
  // [เพิ่ม] ตัวแปรสำหรับ Loading State
  bool _isLoading = false; 

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      // [เพิ่ม] เริ่มแสดง Loading
      setState(() {
        _isLoading = true;
      });

      // จำลองการดีเลย์เชื่อมต่อ Server 2 วินาที
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      final user = User(
        name: 'Admin User',
        email: _emailController.text,
      );

      // [เพิ่ม] หยุด Loading (จริงๆ ไม่ต้องก็ได้เพราะเปลี่ยนหน้าแล้ว แต่ใส่ไว้เพื่อความชัวร์)
      setState(() {
        _isLoading = false;
      });

      Navigator.pushReplacementNamed(
        context, 
        '/home', 
        arguments: user,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            // [เพิ่ม] ตรวจสอบ Form ทันทีเมื่อพิมพ์
            autovalidateMode: AutovalidateMode.onUserInteraction, 
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_person, size: 80, color: Colors.indigo),
                const SizedBox(height: 20),
                const Text('เข้าสู่ระบบ', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'อีเมล',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) => value!.isEmpty ? 'กรุณากรอกอีเมล' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'รหัสผ่าน',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  obscureText: true,
                  validator: (value) => value!.isEmpty ? 'กรุณากรอกรหัสผ่าน' : null,
                ),
                
                Row(
                  children: [
                    Checkbox(
                      value: _rememberMe,
                      onChanged: (value) => setState(() => _rememberMe = value!),
                    ),
                    const Text('จดจำฉันไว้'),
                  ],
                ),
                
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton(
                    // [เพิ่ม] ถ้า Loading อยู่ ให้ปิดปุ่มกด
                    onPressed: _isLoading ? null : _login, 
                    // [เพิ่ม] แสดง CircularProgressIndicator แทน Text
                    child: _isLoading 
                        ? const SizedBox(
                            width: 24, 
                            height: 24, 
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5)
                          )
                        : const Text('เข้าสู่ระบบ'),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/register'),
                  child: const Text('ยังไม่มีบัญชี? ลงทะเบียนที่นี่'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}