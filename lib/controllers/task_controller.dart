// lib/controllers/task_controller.dart
import 'package:get/get.dart';
import '../models/task.dart';

class TaskController extends GetxController {
  final RxList<Task> tasks = <Task>[].obs;
  int _idCounter = 0;

  // Añadir tarea
  void addTask(String title, [String? description]) {
    final task = Task(
      id: (_idCounter++).toString(),
      title: title,
      description: description,
    );
    tasks.add(task);
    // opcional: Get.snackbar('Tarea', 'Añadida');
  }

  // Eliminar por id
  void removeTask(String id) {
    tasks.removeWhere((t) => t.id == id);
  }

  // Alternar completada
  void toggleDone(String id) {
    final index = tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    final t = tasks[index];
    tasks[index] = t.copyWith(isDone: !t.isDone);
  }

  // Actualizar (editar)
  void updateTask(String id, {String? title, String? description}) {
    final index = tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    final t = tasks[index];
    tasks[index] = t.copyWith(
      title: title ?? t.title,
      description: description ?? t.description,
    );
  }

  // Información útil
  int get total => tasks.length;
  int get completed => tasks.where((t) => t.isDone).length;
}
