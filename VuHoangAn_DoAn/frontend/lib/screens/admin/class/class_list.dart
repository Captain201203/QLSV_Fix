import 'package:flutter/material.dart';
import '../../../theme.dart';
import '../../../models/class.dart';
import '../../../services/class_service.dart';
import 'class_form.dart';
import '../student/student_by_class.dart';

class ClassListPage extends StatefulWidget{
  const ClassListPage({super.key});

  @override
  State<ClassListPage> createState() => _ClassListPageState();
}

class _ClassListPageState extends State<ClassListPage>{
  late Future <List<Class>> _classes;

  @override
  void initState(){
    super.initState();
    _loadClasses();
  }

  void _loadClasses(){
    _classes = ClassService.getClasses();
  }

  void _deleteClass(String id) async{
    final confirm = await showDialog<bool>(
      context: context,
      builder:(_) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: const Text('Bạn có chắc muốn xóa lớp học này?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Hủy')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Xóa')),
        ],
      )
    );
    if(confirm == true){
      await ClassService.deleteClass(id);
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Xóa lớp học thành công')),
      );
    }

  }

  Future<void> _navigateToForm({Class? classes}) async{
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ClassFormPage(classes: classes)),
    
    );

    if(result == true){
      setState(_loadClasses);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: const Text("Danh sách lớp học"),
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Class>>(
        future: _classes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          }

          final classes = snapshot.data ?? [];

          if (classes.isEmpty) {
            return const Center(child: Text("Chưa có lớp học nào."));
          }

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                _loadClasses();
              });
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: classes.length,
              itemBuilder: (context, index) {
              final c = classes[index];
              return Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 2,
                child: ListTile(
                  onTap: () {
                    // Chuyển sang màn hình danh sách sinh viên theo lớp
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StudentByClassPage(
                          classItem: c,
                        ),
                      ),
                    );
                  },

                  title: Text("${c.className} (${c.classId})", style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Ngành: ${c.department}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _navigateToForm(classes: c),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteClass(c.id),
                      ),
                    ],
                  ),
                ),
              );
            },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToForm(),
        backgroundColor: kPrimary,
        child: const Icon(Icons.add),
      ),
    );
  }
}