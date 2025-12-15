import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers สำหรับรับค่าจากฟอร์ม
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // ตัวแปรสำหรับควบคุมการแสดงรหัสผ่าน
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // [เพิ่ม 1] ตัวแปร Loading State
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // [เพิ่ม 1] เริ่มสถานะ Loading
      setState(() {
        _isLoading = true;
      });

      // จำลองการส่งข้อมูลไป Server (ดีเลย์ 2 วินาที)
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      // [เพิ่ม 1] จบสถานะ Loading
      setState(() {
        _isLoading = false;
      });

      // ถ้าข้อมูลถูกต้องทั้งหมด
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ลงทะเบียนสำเร็จ! กรุณาเข้าสู่ระบบ')),
      );
      Navigator.pop(context); // กลับไปหน้า Login
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ลงทะเบียน'),
      ),
      // ใช้ SingleChildScrollView เพื่อให้เลื่อนหน้าจอได้เมื่อมีคีย์บอร์ดขึ้นมา
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          // [เพิ่ม 2] ตรวจสอบข้อมูลทันทีที่ผู้ใช้พิมพ์ (Real-time Validation)
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              // --- ชื่อ-นามสกุล ---
              TextFormField(
                controller: _nameController,
                enabled: !_isLoading, // ปิดการพิมพ์ขณะโหลด
                decoration: const InputDecoration(
                  labelText: 'ชื่อ-นามสกุล',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกชื่อ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // --- อีเมล ---
              TextFormField(
                controller: _emailController,
                enabled: !_isLoading,
                decoration: const InputDecoration(
                  labelText: 'อีเมล',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกอีเมล';
                  }
                  if (!value.contains('@')) {
                    return 'รูปแบบอีเมลไม่ถูกต้อง';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // --- เบอร์โทร ---
              TextFormField(
                controller: _phoneController,
                enabled: !_isLoading,
                decoration: const InputDecoration(
                  labelText: 'เบอร์โทร',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกเบอร์โทร';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // --- รหัสผ่าน ---
              TextFormField(
                controller: _passwordController,
                enabled: !_isLoading,
                obscureText: !_isPasswordVisible, // ซ่อน/แสดง รหัสผ่าน
                decoration: InputDecoration(
                  labelText: 'รหัสผ่าน',
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  // ปุ่มไอคอนดวงตาสำหรับเปิด/ปิดรหัสผ่าน
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกรหัสผ่าน';
                  }
                  if (value.length < 6) {
                    return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // --- ยืนยันรหัสผ่าน ---
              TextFormField(
                controller: _confirmPasswordController,
                enabled: !_isLoading,
                obscureText: !_isConfirmPasswordVisible, // ซ่อน/แสดง รหัสผ่าน
                decoration: InputDecoration(
                  labelText: 'ยืนยันรหัสผ่าน',
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  // ปุ่มไอคอนดวงตาสำหรับเปิด/ปิดรหัสผ่าน
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isConfirmPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isConfirmPasswordVisible =
                            !_isConfirmPasswordVisible;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณายืนยันรหัสผ่าน';
                  }
                  // ตรวจสอบว่ารหัสผ่านตรงกับช่องแรกหรือไม่
                  if (value != _passwordController.text) {
                    return 'รหัสผ่านไม่ตรงกัน';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // --- ปุ่มลงทะเบียน ---
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  // ปิดปุ่มเมื่อกำลังโหลด
                  onPressed: _isLoading ? null : _submitForm,
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text(
                          'ลงทะเบียน',
                          style: TextStyle(fontSize: 18),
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