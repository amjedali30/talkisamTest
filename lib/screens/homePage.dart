import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:talkism_task/model/taskModel.dart';
import 'package:talkism_task/provider/taskProvider.dart';
import 'package:talkism_task/screens/createTask.dart';
import 'package:talkism_task/screens/faverateScreen.dart';
import 'package:talkism_task/screens/loginPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var Data = [];
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tasks"),
        actions: [
          // InkWell(
          //   onTap: () {
          //     // Navigator.push(
          //     //   context,
          //     //   MaterialPageRoute(builder: (_) => FaverateScree()),
          //     // );
          //   },
          //   child: Icon(Icons.favorite, color: Colors.red),
          // ),
          SizedBox(width: 10),
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Logout"),
                  content: Text("Are you sure you want to logout?"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () {
                        FirebaseAuth.instance.signOut();
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => LoginPage()),
                          (Route<dynamic> route) => false,
                        );
                      },
                      child: Text("Logout"),
                    ),
                  ],
                ),
              );
            },
            child: Icon(Icons.logout, color: Colors.black),
          ),
          SizedBox(width: 10),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateTaskPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: provider.getListing(),
        builder: (context, snapshot) {
          final docs = snapshot.data?.docs ?? [];

          // List <Taskmodel> taskData=doc
          // List<Map<>> taskList =
          //     snapshot.data?.docs
          //         .map((doc) => doc.data() as Map<String, dynamic>)
          //         .toList() ??
          //     [];
          List<Taskmodel> taskList = docs.map((doc) {
            return Taskmodel.fromMap(
              doc.data() as Map<String, dynamic>,
              doc.id,
            );
          }).toList();
          print("------------ ------------");

          print(taskList);

          return Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FaverateScree(task: taskList),
                    ),
                  );
                },
                child: const Text("Favorites"),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: taskList.length,
                  itemBuilder: (context, index) {
                    final task = taskList[index];

                    return Slidable(
                      startActionPane: ActionPane(
                        motion: ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (cv) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CreateTaskPage(
                                    isEdit: true,
                                    taskNme: task.taskName,
                                    docid: docs[index].id,
                                  ),
                                ),
                              );
                            },
                            backgroundColor: const Color.fromARGB(
                              255,
                              54,
                              57,
                              244,
                            ),
                            icon: Icons.edit,
                            label: "Edit",
                          ),
                        ],
                      ),

                      child: Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          title: Text(task.taskName ?? ''),
                          trailing: IconButton(
                            onPressed: () {
                              if (task.isFaverate) {
                                provider.removeFaverateTask(docs[index].id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Task removed from faverate"),
                                  ),
                                );
                              } else {
                                provider.addTofaverateTask(docs[index].id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Task added to faverate"),
                                  ),
                                );
                              }
                            },
                            icon: Icon(
                              Icons.favorite,
                              color: task.isFaverate == true
                                  ? Colors.red
                                  : Colors.black,
                            ),
                          ),
                          onLongPress: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text("Confirmation"),
                                content: Text(
                                  "Are you sure you want to delete?",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      provider.deleteTask(docs[index].id);
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text("Task deleted"),
                                        ),
                                      );
                                    },
                                    child: Text("Delete"),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
