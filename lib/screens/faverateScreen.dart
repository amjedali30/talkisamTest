import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talkism_task/model/taskModel.dart';
import 'package:talkism_task/provider/taskProvider.dart';

class FaverateScree extends StatefulWidget {
  FaverateScree({super.key, required this.task});
  List<Taskmodel> task = [];

  @override
  State<FaverateScree> createState() => _FaverateScreeState();
}

class _FaverateScreeState extends State<FaverateScree> {
  var taskData = [];
  @override
  initState() {
    // TODO: implement initState
    super.initState();
    print(widget.task);
    favData();
  }

  // void favData() {
  //   taskData = widget.task.where((task) => task.isFaverate == true).toList();

  //   taskData.sort((a, b) {
  //     print(a);
  //     print(b);
  //     final aTime = a['favUpdatedTime'] as Timestamp;
  //     final bTime = b['favUpdatedTime'] as Timestamp;

  //     return bTime.compareTo(aTime);
  //   });
  // }

  void favData() {
    // taskData = widget.task.where((task) => task.isFaverate == true).toList();

    for (var i = 0; i < widget.task.length; i++) {
      if (widget.task[i].isFaverate == true) {
        setState(() {
          taskData.add(widget.task[i]);
        });
      }
    }
    setState(() {});
    taskData.sort((a, b) {
      final aTime = a.favUpdatedTime!;
      final bTime = b.favUpdatedTime!;
      return bTime.compareTo(aTime);
    });

    // taskData = widget.task; // Missing
    setState(() {});
    print(taskData);
  }

  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);
    print(taskData);
    return Scaffold(
      appBar: AppBar(title: Text("Faverate Task")),

      body: taskData.isEmpty
          ? Center(child: Text("No Faverate Tasks"))
          : ListView.builder(
              itemCount: taskData.length,
              itemBuilder: (context, index) {
                Taskmodel doc = taskData[index];
                // final task = doc.data();

                return Card(
                  child: ListTile(
                    title: Text(doc.taskName ?? ''),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () async {
                        // await provider.removeFaverateTask(doc.id);

                        setState(() {
                          taskData.removeAt(index);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Task Removed")),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
