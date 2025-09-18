// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TaskController controller = Get.find<TaskController>();
  final TextEditingController titleCtrl = TextEditingController();
  final TextEditingController descCtrl = TextEditingController();

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  void _addTask() {
    final title = titleCtrl.text.trim();
    if (title.isEmpty) {
      Get.snackbar('Error', 'El título no puede estar vacío');
      return;
    }
    controller.addTask(
      title,
      descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
    );
    titleCtrl.clear();
    descCtrl.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task - GetX'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12.0), // slide menciona padding
        child: Column(
          children: [
            // Entrada para nueva tarea (Expanded no necesario aquí, pero la presentación menciona Expanded)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Título',
                      hintText: 'Escribe una tarea',
                    ),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Text('Añadir'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(
                labelText: 'Descripción (opcional)',
              ),
            ),
            const SizedBox(height: 12),
            // Lista de tareas: usamos Obx para que la UI se reconstruya cuando cambie tasks
            Expanded(
              child: Obx(() {
                final tasks = controller.tasks;
                if (tasks.isEmpty) {
                  return const Center(child: Text('No hay tareas'));
                }
                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final Task t = tasks[index];
                    return Dismissible(
                      key: Key(t.id),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      direction: DismissDirection.startToEnd,
                      onDismissed: (_) => controller.removeTask(t.id),
                      child: Card(
                        child: ListTile(
                          leading: Checkbox(
                            value: t.isDone,
                            onChanged: (_) => controller.toggleDone(t.id),
                          ),
                          title: Text(
                            t.title,
                            style: TextStyle(
                              decoration: t.isDone
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                          subtitle: t.description == null
                              ? null
                              : Text(t.description!),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => controller.removeTask(t.id),
                          ),
                          onTap: () {
                            // ejemplo simple: alterna completado al tocar
                            controller.toggleDone(t.id);
                          },
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            // Información al pie
            Obx(
              () => Text(
                'Total: ${controller.total} • Completadas: ${controller.completed}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
