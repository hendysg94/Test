import 'package:flutter/material.dart';
import 'login_screen.dart';

class TodoScreen extends StatefulWidget {
  final String username;
  const TodoScreen({super.key, required this.username});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<Map<String, dynamic>> _todos = [];
  final _controller = TextEditingController();

  void _addTodo() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() => _todos.add({'title': text, 'done': false}));
    _controller.clear();
  }

  void _toggleDone(int i) => setState(() => _todos[i]['done'] = !_todos[i]['done']);

  void _delete(int i) => setState(() => _todos.removeAt(i));

  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Halo, ${widget.username}!'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Tambah tugas...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTodo,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ),
          Expanded(
            child: _todos.isEmpty
                ? const Center(child: Text('Belum ada tugas', style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    itemCount: _todos.length,
                    itemBuilder: (_, i) => ListTile(
                      leading: Checkbox(
                        value: _todos[i]['done'],
                        onChanged: (_) => _toggleDone(i),
                        activeColor: Colors.indigo,
                      ),
                      title: Text(
                        _todos[i]['title'],
                        style: TextStyle(
                          decoration: _todos[i]['done'] ? TextDecoration.lineThrough : null,
                          color: _todos[i]['done'] ? Colors.grey : Colors.black,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _delete(i),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
