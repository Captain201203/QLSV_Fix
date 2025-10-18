import 'package:flutter/material.dart';
import 'study_info_screen.dart';
import 'exam_schedule_screen.dart';
import 'notification_screen.dart';
import 'settings_screen.dart';
import '../../models/student.dart';


class HomeScreen extends StatefulWidget {
  final String className;
  const HomeScreen({super.key, required this.className});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late List<Widget> _screens;

  // Danh sách các màn hình tương ứng từng mục
  @override
  void initState() {
    super.initState();
    _screens = [
      HomeContent(className: widget.className), // truyền className
      StudyInfoScreen(className: widget.className),
      const ExamScheduleScreen(),
      const NotificationScreen(),
      const SettingsScreen(),
    ];
  }

  // Khi nhấn vào mục dưới thanh điều hướng
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.black45,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'TKB'),
          BottomNavigationBarItem(icon: Icon(Icons.edit_calendar), label: 'Lịch thi'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Thông báo'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Cài đặt'),
        ],
      ),
    );
  }
}
class HomeContent extends StatelessWidget {
  final String className;
  const HomeContent({super.key, required this.className});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Image.network(
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-tELDvl_eNyJhTKgJR8nS2zRZwIURWIy_Sw&s',
  height: 45,
),

                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Tri thức - Đạo đức - Sáng tạo',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(thickness: 1),

          // 🔸 Tiêu đề Truy cập nhanh
          const Padding(
            padding: EdgeInsets.only(left: 16, top: 8, bottom: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Truy cập nhanh',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          // 🔹 Các ô truy cập nhanh
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildQuickItem(
                  context,
                  icon: Icons.people_alt,
                  title: 'Thời khóa biểu',
                  color: Colors.greenAccent.shade100,
                  onTap: () {
                    Navigator.push(
                      context,
                        MaterialPageRoute(builder: (_) => StudyInfoScreen(className: className)),
                    );
                  },
                ),
                _buildQuickItem(
                  context,
                  icon: Icons.edit_calendar,
                  title: 'Lịch thi',
                  color: Colors.purpleAccent.shade100,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ExamScheduleScreen()),
                    );
                  },
                ),
                _buildQuickItem(
                  context,
                  icon: Icons.fact_check,
                  title: 'Điểm danh',
                  color: Colors.orangeAccent.shade100,
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Tin HUTECH',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
  'https://urbanvietnam.vn/images/HUTECH.jpg',
  fit: BoxFit.cover,
),

            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  Widget _buildQuickItem(BuildContext context,
      {required IconData icon,
      required String title,
      required Color color,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color,
              radius: 25,
              child: Icon(icon, color: Colors.black87, size: 28),
            ),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
