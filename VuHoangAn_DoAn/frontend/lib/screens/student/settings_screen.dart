import 'package:flutter/material.dart';
import 'score_screen.dart'; // 👉 Thêm dòng này để liên kết qua màn hình xem điểm

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cài đặt',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ListTile(
            leading: Icon(Icons.person, color: Colors.blue),
            title: Text('Nguyễn Phương Linh'),
            subtitle: Text('2280601727'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.school, color: Colors.green),
            title: const Text('Xem điểm'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ScoreScreen()),
              );
            },
          ),
          const Divider(),
          SwitchListTile(
            value: true,
            onChanged: (val) {},
            title: const Text('Nhận thông báo'),
            secondary: const Icon(Icons.notifications),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.lock, color: Colors.orange),
            title: const Text('Đổi mật khẩu'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Đăng xuất'),
            onTap: () {
              Navigator.pop(context); // quay lại màn hình trước
            },
          ),
        ],
      ),
    );
  }
}
