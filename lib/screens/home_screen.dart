import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    tasks =
    await StorageService.loadTasks();

    setState(() {});
  }

  addTask() {
    TextEditingController controller =
    TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Task"),

          content: TextField(
            controller: controller,
            decoration:
            const InputDecoration(
              hintText:
              "Enter task",
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                    context);
              },
              child:
              const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () async {
                if (controller
                    .text
                    .isNotEmpty) {
                  tasks.add(
                    Task(
                      title:
                      controller
                          .text,
                    ),
                  );

                  await StorageService
                      .saveTasks(
                      tasks);

                  setState(() {});

                  Navigator.pop(
                      context);
                }
              },
              child:
              const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  deleteTask(index) async {
    tasks.removeAt(index);

    await StorageService
        .saveTasks(tasks);

    setState(() {});
  }

  toggleTask(index) async {
    tasks[index].isCompleted =
    !tasks[index]
        .isCompleted;

    await StorageService
        .saveTasks(tasks);

    setState(() {});
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Task Manager"),

        centerTitle: true,

        actions: [
          IconButton(
            icon:
            const Icon(Icons.add),
            onPressed:
            addTask,
          )
        ],
      ),

      body: tasks.isEmpty
          ? const Center(
          child:
          Text("No Tasks"))
          : ListView.builder(
        itemCount:
        tasks.length,

        itemBuilder:
            (_, index) {

          return Card(
            margin:
            const EdgeInsets
                .all(10),

            child:
            ListTile(

              leading:
              Checkbox(
                value:
                tasks[
                index]
                    .isCompleted,

                onChanged:
                    (_) {
                  toggleTask(
                      index);
                },
              ),

              title: Text(

                tasks[index]
                    .title,

                style:
                TextStyle(
                  decoration:
                  tasks[index]
                      .isCompleted
                      ? TextDecoration
                      .lineThrough
                      : null,
                ),
              ),

              trailing:
              IconButton(
                icon:
                const Icon(
                  Icons.delete,
                  color:
                  Colors.red,
                ),

                onPressed:
                    () {
                  deleteTask(
                      index);
                },
              ),
            ),
          );
        },
      ),

      floatingActionButton:
      FloatingActionButton(
        onPressed: addTask,

        child:
        const Icon(Icons.add),
      ),
    );
  }
}