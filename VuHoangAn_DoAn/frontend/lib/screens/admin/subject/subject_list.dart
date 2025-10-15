import 'package:flutter/material.dart';
import '../../../theme.dart';
import 'subject_form.dart';
import '../../../models/subject.dart';
import '../../../services/subject_service.dart';

class SubjectListPage extends StatefulWidget {
  const SubjectListPage({super.key});

  @override
  State<SubjectListPage> createState() => _SubjectListPageState();
}

class _SubjectListPageState extends State<SubjectListPage> {
  List<Subject> _subjects = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSubjects();
  }

  Future<void> _loadSubjects() async {
    try {
      setState(() => _loading = true);
      final subjects = await SubjectService.getSubjects();
      setState(() {
        _subjects = subjects;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi khi tải danh sách môn học: $e')),
      );
    }
  }

  Future<void> _addNewSubject(Subject subject) async {
    try {
      final newSubject = await SubjectService.createSubject(subject);
      setState(() => _subjects.add(newSubject));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Thêm môn học thành công!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Lỗi khi thêm môn học: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _updateSubject(String id, Subject subject) async {
    try {
      final updated = await SubjectService.updateSubject(id, subject.toJson());
      final index = _subjects.indexWhere((s) => s.id == id);
      if (index != -1) {
        setState(() => _subjects[index] = updated);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cập nhật môn học thành công!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Lỗi khi cập nhật môn học: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _deleteSubject(String id, int index) async {
    try {
      await SubjectService.deleteSubject(id);
      setState(() => _subjects.removeAt(index));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Xóa môn học thành công!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Lỗi khi xóa môn học: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: const Text('Danh Sách Môn Học'),
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kPrimary,
        onPressed: () async {
          final newSubject = await Navigator.push<Subject>(
            context,
            MaterialPageRoute(builder: (context) => const SubjectForm()),
          );
          if (newSubject != null) {
            await _addNewSubject(newSubject);
          }
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadSubjects,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _subjects.length,
                itemBuilder: (context, index) {
                  final subject = _subjects[index];
                  return Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: kPrimary.withValues(alpha: 0.1),
                        child: Text(
                          subject.subjectId,
                          style: TextStyle(
                            color: kPrimaryDark,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      title: Text(
                        subject.subjectName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Khoa: ${subject.department}',
                            style: TextStyle(color: Colors.grey.shade700),
                          ),
                          Text(
                            'Số tín chỉ: ${subject.credits}',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // 🟦 Nút sửa môn học
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blueAccent),
                            onPressed: () async {
                              final updatedSubject = await Navigator.push<Subject>(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SubjectForm(subject: subject),
                                ),
                              );
                              if (updatedSubject != null) {
                                await _updateSubject(subject.id, updatedSubject);
                              }
                            },
                          ),
                          // 🟥 Nút xóa
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                            onPressed: () => _deleteSubject(subject.id, index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
