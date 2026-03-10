import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list_app/viewModels/task_view_model.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TaskViewModel>();
    
    // Loader
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    // Empty 
    if (viewModel.tasks.isEmpty) {
      return const Center(child: Text("No tasks found. Add one below!"));
    }

    return RefreshIndicator(
      onRefresh: () => viewModel.fetchTasks(),
      child: ListView.builder(
        itemCount: viewModel.tasks.length,
        itemBuilder: (context, index) {
          final task = viewModel.tasks[index];
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),

              // Custom Circular Checkbox Look
              leading: GestureDetector(
                onTap: () {
                  task.isCompleted = !task.isCompleted;
                  viewModel.updateTask(task);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: task.isCompleted ? Colors.green : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: task.isCompleted
                          ? Colors.green
                          : Colors.grey.shade400,
                      width: 2,
                    ),
                  ),
                  child: task.isCompleted
                      ? const Icon(Icons.check, size: 18, color: Colors.white)
                      : null,
                ),
              ),

              // Task Title 
              title: Text(
                task.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: task.isCompleted ? Colors.grey : Colors.black87,
                  decoration: task.isCompleted
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),

              // Delte Icon
              trailing: IconButton(
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red.shade300,
                ),
                onPressed: () => viewModel.deleteTask(task.id),
              ),
            ),
          );
        },
      ),
    );
  }
}
