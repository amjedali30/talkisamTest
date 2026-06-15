import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talkism_task/provider/taskProvider.dart';

class CreateTaskPage extends StatefulWidget {
  const CreateTaskPage({
    super.key,
    this.isEdit = false,
    this.taskNme,
    this.docid,
  });

  final bool isEdit;
  final String? taskNme;
  final String? docid;

  @override
  State<CreateTaskPage> createState() => _CreateTaskPageState();
}

class _CreateTaskPageState extends State<CreateTaskPage> {
  final TextEditingController taskController = TextEditingController();

  @override
  void dispose() {
    taskController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    if (widget.isEdit) {
      taskController.text = widget.taskNme!;
    }

    super.initState();
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(widget.isEdit ? 'Edit Task' : 'Create Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: taskController,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Please enter task name";
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'Enter Task',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (!formKey.currentState!.validate()) {
                    return;
                  }
                  if (taskController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please enter task name")),
                    );
                    return;
                  }
                  if (widget.isEdit) {
                    provider.editTask(widget.docid!, taskController.text);
                  } else {
                    provider.createTask(taskController.text);
                  }
                  Navigator.pop(context);
                },
                child: Text(widget.isEdit ? 'Update Task' : 'Save Task'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
