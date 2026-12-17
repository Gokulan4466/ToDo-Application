import 'package:flutter/material.dart';

void main() => runApp(const TodoApp());

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  final List<TodoTask> _tasks = [
    TodoTask(title: 'Complete UI design', details: 'Build the main screen layout', category: 'Study'),
    TodoTask(title: 'Prepare GitHub repository', details: 'Organize project files and README', category: 'Project'),
    TodoTask(title: 'Take app screenshots', details: 'Capture each important screen', category: 'Personal'),
  ];

  String _selectedCategory = 'All';

  List<TodoTask> get _visibleTasks => _selectedCategory == 'All'
      ? _tasks
      : _tasks.where((task) => task.category == _selectedCategory).toList();

  Future<void> _openAddTask() async {
    final task = await Navigator.push<TodoTask>(
      context,
      MaterialPageRoute(builder: (_) => const AddTaskScreen()),
    );
    if (task != null) setState(() => _tasks.insert(0, task));
  }

  void _deleteTask(TodoTask task) {
    setState(() => _tasks.remove(task));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Task deleted')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Tasks',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3157D5)),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F7FB),
          foregroundColor: Color(0xFF172033),
        ),
      ),
      home: HomeScreen(
        tasks: _visibleTasks,
        allTasks: _tasks,
        selectedCategory: _selectedCategory,
        onCategoryChanged: (value) => setState(() => _selectedCategory = value),
        onAdd: _openAddTask,
        onToggle: (task) => setState(() => task.isDone = !task.isDone),
        onDelete: _deleteTask,
      ),
    );
  }
}

class TodoTask {
  TodoTask({required this.title, required this.details, required this.category, this.isDone = false});
  final String title;
  final String details;
  final String category;
  bool isDone;
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key, required this.tasks, required this.allTasks, required this.selectedCategory,
    required this.onCategoryChanged, required this.onAdd, required this.onToggle, required this.onDelete,
  });

  final List<TodoTask> tasks;
  final List<TodoTask> allTasks;
  final String selectedCategory;
  final ValueChanged<String> onCategoryChanged;
  final VoidCallback onAdd;
  final ValueChanged<TodoTask> onToggle;
  final ValueChanged<TodoTask> onDelete;

  @override
  Widget build(BuildContext context) {
    final completed = allTasks.where((task) => task.isDone).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'About this app',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen())),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onAdd,
        icon: const Icon(Icons.add),
        label: const Text('Add task'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF3157D5), Color(0xFF6385F0)]),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Stay organized ✨', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('$completed of ${allTasks.length} tasks completed', style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  minHeight: 8,
                  value: allTasks.isEmpty ? 0 : completed / allTasks.length,
                  backgroundColor: Colors.white30,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 24),
          const Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, children: ['All', 'Study', 'Project', 'Personal'].map((category) =>
            ChoiceChip(
              label: Text(category),
              selected: selectedCategory == category,
              onSelected: (_) => onCategoryChanged(category),
            )).toList()),
          const SizedBox(height: 24),
          Row(children: [
            const Expanded(child: Text('Your tasks', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            Text('${tasks.length} items', style: const TextStyle(color: Colors.grey)),
          ]),
          const SizedBox(height: 12),
          if (tasks.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(24), child: Text('No tasks here. Add a task to get started!')))
          else
            ...tasks.map((task) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                leading: Checkbox(value: task.isDone, onChanged: (_) => onToggle(task)),
                title: Text(task.title, style: TextStyle(
                  fontWeight: FontWeight.w600,
                  decoration: task.isDone ? TextDecoration.lineThrough : null,
                  color: task.isDone ? Colors.grey : const Color(0xFF172033),
                )),
                subtitle: Text('${task.details}\n${task.category}', maxLines: 2, overflow: TextOverflow.ellipsis),
                isThreeLine: true,
                trailing: IconButton(icon: const Icon(Icons.delete_outline, color: Colors.redAccent), onPressed: () => onDelete(task)),
              ),
            )),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _detailsController = TextEditingController();
  String _category = 'Study';

  @override
  void dispose() {
    _titleController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  void _saveTask() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context, TodoTask(
      title: _titleController.text.trim(),
      details: _detailsController.text.trim().isEmpty ? 'No details added' : _detailsController.text.trim(),
      category: _category,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a task')),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          const Text('What do you need to do?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Add a task and choose a category.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Task title *', hintText: 'e.g. Finish assignment', border: OutlineInputBorder()),
            validator: (value) => value == null || value.trim().isEmpty ? 'Please enter a task title' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _detailsController,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Details', hintText: 'Add a short description', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _category,
            decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
            items: ['Study', 'Project', 'Personal'].map((value) => DropdownMenuItem(value: value, child: Text(value))).toList(),
            onChanged: (value) => setState(() => _category = value ?? 'Study'),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(onPressed: _saveTask, icon: const Icon(Icons.save), label: const Text('Save task')),
          OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ]),
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('About')),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
        Icon(Icons.check_circle_outline, size: 60, color: Color(0xFF3157D5)),
        SizedBox(height: 16),
        Text('UI Development & Navigation', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        Text('A simple Flutter To-Do application demonstrating reusable UI components, screen navigation, form validation, task management, and category filtering.'),
      ]),
    ),
  );
}
