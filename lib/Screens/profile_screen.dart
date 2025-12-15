import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  final User user;
  const ProfileScreen({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _emailController = TextEditingController(text: widget.user.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final updatedUser = User(
        name: _nameController.text,
        email: _emailController.text,
      );
      // แสดง SnackBar แจ้งเตือนเล็กน้อยก่อนปิดหน้า
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('บันทึกข้อมูลเรียบร้อย')),
      );
      Navigator.pop(context, updatedUser);
    }
  }

  // ฟังก์ชันสำหรับกำหนดสไตล์ของ Input Field ให้เหมือนกัน
  InputDecoration _buildInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true, // เติมสีพื้นหลังจางๆ
      fillColor: Colors.grey[50],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12), // ขอบมน
        borderSide: BorderSide.none, // ซ่อนเส้นขอบตอนปกติ
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[200]!), // เส้นขอบสีจางตอนไม่ได้เลือก
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.primary, // สีหลักเมื่อเลือก
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      // เปลี่ยนสีพื้นหลังให้ดูสะอาดตา
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('แก้ไขข้อมูลส่วนตัว'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      // ใช้ SingleChildScrollView เพื่อรองรับหน้าจอเล็ก
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // --- ส่วนหัว: รูปโปรไฟล์ ---
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  // วงกลมรูปภาพหลัก
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: colorScheme.primary, width: 3), // ขอบสีหลัก
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: colorScheme.primaryContainer,
                      child: Icon(Icons.person, size: 70, color: colorScheme.primary),
                    ),
                  ),
                  // ไอคอนกล้องถ่ายรูปเล็กๆ (เพื่อความสวยงาม)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.user.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 30),

            // --- ส่วนฟอร์ม: ใช้ Card เพื่อให้ดูมีมิติ ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ข้อมูลพื้นฐาน', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[700])),
                        const SizedBox(height: 20),
                        
                        // ช่องกรอกชื่อ
                        TextFormField(
                          controller: _nameController,
                          decoration: _buildInputDecoration('ชื่อ-นามสกุล', Icons.person_outline),
                          validator: (v) => v!.isEmpty ? 'กรุณากรอกชื่อ' : null,
                        ),
                        const SizedBox(height: 20),
                        
                        // ช่องกรอกอีเมล
                        TextFormField(
                          controller: _emailController,
                          decoration: _buildInputDecoration('อีเมล', Icons.email_outlined),
                          validator: (v) => v!.isEmpty ? 'กรุณากรอกอีเมล' : null,
                        ),
                        const SizedBox(height: 30),

                        // ปุ่มบันทึก
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: FilledButton(
                            onPressed: _saveProfile,
                            style: FilledButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'บันทึกการเปลี่ยนแปลง',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}