import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'profile_screen.dart';

class EmailItem {
  String title;
  String sender;
  String time;
  String preview;
  IconData icon;

  EmailItem({
    required this.title,
    required this.sender,
    required this.time,
    required this.preview,
    required this.icon,
  });
}

class InboxScreen extends StatefulWidget {
  final String username;

  const InboxScreen({super.key, this.username = 'Rhonda'});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  // Data list utama untuk fitur CRUD
  final List<EmailItem> _emails = [
    EmailItem(
      title: 'Weekly Tech Newsletter',
      sender: 'news@technews.com',
      time: 'Mon, 17 Aug 2026, 09.00 AM',
      preview: 'Check out the top 10 frameworks to learn this year...',
      icon: Icons.article,
    ),
    EmailItem(
      title: 'Family Dinner Plan',
      sender: 'mom@gmail.com',
      time: 'Mon, 17 Aug 2026, 08.45 AM',
      preview: 'Don’t forget to bring the dessert we discussed...',
      icon: Icons.person,
    ),
    EmailItem(
      title: 'Project Milestone Meeting',
      sender: 'boss@altaglobalsch.com',
      time: 'Mon, 17 Aug 2026, 08.30 AM',
      preview: 'We will review the final prototype presentation tomorrow morning.',
      icon: Icons.groups,
    ),
  ];

  // 1. CREATE: Dialog untuk menambah email baru
  void _showAddEmailDialog() {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController senderController = TextEditingController();
    final TextEditingController previewController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Email'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Email Title')),
              TextField(controller: senderController, decoration: const InputDecoration(labelText: 'Sender')),
              TextField(controller: previewController, decoration: const InputDecoration(labelText: 'Preview Message')),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white),
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  setState(() {
                    _emails.add(EmailItem(
                      title: titleController.text,
                      sender: senderController.text.isEmpty ? 'unknown@domain.com' : senderController.text,
                      time: 'Just now',
                      preview: previewController.text.isEmpty ? 'No additional text...' : previewController.text,
                      icon: Icons.mail,
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  // 2. UPDATE: Dialog untuk mengedit email yang sudah ada
  void _showEditEmailDialog(int index) {
    final EmailItem email = _emails[index];
    final TextEditingController titleController = TextEditingController(text: email.title);
    final TextEditingController previewController = TextEditingController(text: email.preview);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Email'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Email Title')),
              TextField(controller: previewController, decoration: const InputDecoration(labelText: 'Preview Message')),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white),
              onPressed: () {
                setState(() {
                  email.title = titleController.text;
                  email.preview = previewController.text;
                });
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // 3. DELETE: Menghapus email dari list
  void _deleteEmail(int index) {
    setState(() {
      _emails.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Email deleted successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Inbox (CRUD)', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          // Tombol CREATE (+ Add)
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.black, size: 28),
            onPressed: _showAddEmailDialog,
            tooltip: 'Add Email',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Manage your priority emails (Tap edit to update, trash to delete):',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 12),

            // 4. READ: Menampilkan data secara dinamis pakai ListView.builder
            Expanded(
              child: ListView.builder(
                itemCount: _emails.length,
                itemBuilder: (context, index) {
                  final email = _emails[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(email.icon, color: Colors.black, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                email.title,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                email.sender,
                                style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                email.preview,
                                style: const TextStyle(fontSize: 12, color: Colors.grey),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        // Tombol UPDATE (Edit)
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, color: Colors.blueGrey, size: 20),
                          onPressed: () => _showEditEmailDialog(index),
                        ),
                        // Tombol DELETE (Hapus)
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                          onPressed: () => _deleteEmail(index),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: 1,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => DashboardScreen(username: widget.username)),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => ProfileScreen(username: widget.username)),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mail_outline),
            label: 'Inbox',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}