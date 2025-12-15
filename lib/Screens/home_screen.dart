import 'package:flutter/material.dart';
import '../models/user_model.dart';

// ...
class HomeScreen extends StatefulWidget { // เปลี่ยนเป็น StatefulWidget เพื่ออัปเดตค่า UI
  final dynamic user;
  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late User currentUser;

  @override
  void initState() {
    super.initState();
    currentUser = widget.user as User;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าหลัก'),
        actions: [
          // [เพิ่ม] ปุ่มแก้ไข Profile
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              // รอรับค่าที่ส่งกลับมาจากหน้า Profile
              final result = await Navigator.pushNamed(
                context, 
                '/profile', 
                arguments: currentUser
              );

              // ถ้ามีการส่งค่ากลับมา ให้อัปเดตหน้าจอ
              if (result != null && result is User) {
                setState(() {
                  currentUser = result;
                });
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context, 
                '/login', 
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 20),
            // ใช้ข้อมูลจากตัวแปร currentUser
            Text('ยินดีต้อนรับ, ${currentUser.name}', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Text('อีเมล: ${currentUser.email}', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}