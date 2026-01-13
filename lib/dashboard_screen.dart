import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import 'task_model.dart';
import 'task_repository.dart';
import 'widgets/task_card.dart';
import 'widgets/add_edit_task_dialog.dart';
import 'welcome_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  late Future<List<Task>> _tasksFuture;
  final TaskRepository _repo = TaskRepository();

  final TextEditingController _searchCtrl = TextEditingController();
  String _keyword = '';

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  void _loadTasks() {
    _tasksFuture = _repo.getTasks();
    if (mounted) setState(() {});
  }

  // ================= CRUD SQLITE =================

  Future<void> _toggleComplete(Task task) async {
    task.isCompleted = !task.isCompleted;
    task.updatedAt = DateTime.now().toIso8601String();
    await _repo.updateTask(task);
    _loadTasks();
  }

  Future<void> _deleteTask(Task task) async {
    await _repo.deleteTask(task.id);
    _loadTasks();

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Task berhasil dihapus')));
    }
  }

  // ================= WHATSAPP =================

  Future<void> _sendToWhatsApp(Task task) async {
    final TextEditingController phoneCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Kirim ke WhatsApp'),
        content: TextField(
          controller: phoneCtrl,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            hintText: '62812xxxx',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Kirim'),
          ),
        ],
      ),
    );

    if (ok != true) return;

    final phone = phoneCtrl.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (phone.isEmpty) return;

    final due = task.dueDate != null
        ? DateFormat('dd MMM yyyy').format(DateTime.parse(task.dueDate!))
        : '-';

    final message =
        '📌 *TASK JADWALKU*\n\n'
        '📝 ${task.title}\n'
        '📄 ${task.description.isEmpty ? '-' : task.description}\n'
        '📅 Deadline: $due\n'
        '✅ Status: ${task.isCompleted ? 'Selesai' : 'Belum selesai'}';

    final uri = Uri.parse(
      'https://wa.me/$phone?text=${Uri.encodeComponent(message)}',
    );

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  // ================= DETAIL (EDIT AMAN) =================

  void _showDetail(Task task) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(task.title),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Deskripsi:\n${task.description.isEmpty ? '-' : task.description}',
              ),
              const SizedBox(height: 10),
              Text(
                'Deadline: ${task.dueDate != null ? DateFormat('dd MMM yyyy').format(DateTime.parse(task.dueDate!)) : '-'}',
              ),
              const Divider(height: 30),

              ListTile(
                leading: const Icon(Icons.edit, color: Colors.blue),
                title: const Text('Edit Task'),
                onTap: () async {
                  Navigator.pop(context);
                  final updated = await showDialog<Task>(
                    context: context,
                    builder: (_) => AddEditTaskDialog(task: task),
                  );
                  if (updated != null) {
                    await _repo.updateTask(updated);
                    _loadTasks();
                  }
                },
              ),
              ListTile(
                leading: Icon(
                  task.isCompleted ? Icons.undo : Icons.check_circle_outline,
                  color: Colors.green,
                ),
                title: Text(
                  task.isCompleted ? 'Batal Selesai' : 'Tandai Selesai',
                ),
                onTap: () async {
                  Navigator.pop(context);
                  await _toggleComplete(task);
                  setState(() => _currentIndex = task.isCompleted ? 1 : 0);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text(
                  'Hapus Task',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  await _deleteTask(task);
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF25D366),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            icon: const Icon(Icons.send),
            label: const Text('Kirim WhatsApp'),
            onPressed: () {
              Navigator.pop(context);
              _sendToWhatsApp(task);
            },
          ),
        ],
      ),
    );
  }

  // ================= LOGOUT =================

  Future<void> _confirmLogout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (ok == true && mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
        (_) => false,
      );
    }
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    final Widget content = _currentIndex == 2
        ? const ProfileScreen()
        : FutureBuilder<List<Task>>(
            future: _tasksFuture,
            builder: (_, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final tasks = snapshot.data!;
              final filtered = tasks.where((t) {
                final matchStatus = _currentIndex == 0
                    ? !t.isCompleted
                    : t.isCompleted;

                final matchKeyword =
                    t.title.toLowerCase().contains(_keyword.toLowerCase()) ||
                    t.description.toLowerCase().contains(
                      _keyword.toLowerCase(),
                    );

                return matchStatus && matchKeyword;
              }).toList();

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      controller: _searchCtrl,
                      onChanged: (v) => setState(() => _keyword = v),
                      decoration: InputDecoration(
                        hintText: 'Cari task...',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: filtered.isEmpty
                        ? const Center(child: Text('Task tidak ditemukan'))
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 140),
                            itemCount: filtered.length,
                            itemBuilder: (_, i) => TaskCard(
                              task: filtered[i],
                              onTap: () => _showDetail(filtered[i]),
                              onCheckboxChanged: (_) =>
                                  _toggleComplete(filtered[i]),
                            ),
                          ),
                  ),
                ],
              );
            },
          );

    return Scaffold(
      appBar: AppBar(
        title: const Text('JadwalKu'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => setState(() => _currentIndex = 2),
          ),
          IconButton(icon: const Icon(Icons.logout), onPressed: _confirmLogout),
        ],
      ),
      body: content,

      // ===== TOMBOL TAMBAH MEMANJANG =====
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _currentIndex == 0
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.35),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () async {
                      final newTask = await showDialog<Task>(
                        context: context,
                        builder: (_) => const AddEditTaskDialog(),
                      );

                      if (newTask != null) {
                        await _repo.insertTask(newTask);
                        _loadTasks();
                      }
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_circle_outline, color: Colors.white),
                        SizedBox(width: 10),
                        Text(
                          'Tambah Task Baru',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : null,

      // ===== SALOMON BOTTOM BAR DENGAN BORDER =====
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: SalomonBottomBar(
              currentIndex: _currentIndex,
              onTap: (i) => setState(() => _currentIndex = i),
              items: [
                SalomonBottomBarItem(
                  icon: const Icon(Icons.home),
                  title: const Text('Beranda'),
                  selectedColor: Colors.blue,
                ),
                SalomonBottomBarItem(
                  icon: const Icon(Icons.check_circle_outline),
                  title: const Text('Selesai'),
                  selectedColor: Colors.green,
                ),
                SalomonBottomBarItem(
                  icon: const Icon(Icons.person),
                  title: const Text('Profil'),
                  selectedColor: Colors.amber,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
