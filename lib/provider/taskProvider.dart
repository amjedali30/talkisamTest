import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:talkism_task/model/taskModel.dart';

class TaskProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool isLoading = false;
  QuerySnapshot<Map<String, dynamic>>? taskList;

  Stream<QuerySnapshot> getListing() {
    final user = FirebaseAuth.instance.currentUser;
    dynamic querySnapshot = _firestore
        .collection('tasks')
        .where('userId', isEqualTo: user!.uid)
        .orderBy("createdAt", descending: true)
        .snapshots();

    return querySnapshot;
  }

  addTofaverateTask(String taskId) async {
    try {
      await _firestore.collection('tasks').doc(taskId).update({
        'isFaverate': true,
        'favUpdatedTime': FieldValue.serverTimestamp(),
      });
      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  // Stream<QuerySnapshot<Map<String, dynamic>>> getFaverateTasks() {
  //   final user = FirebaseAuth.instance.currentUser;

  //   return _firestore
  //       .collection('tasks')
  //       .where('userId', isEqualTo: user!.uid)
  //       .where('isFaverate', isEqualTo: true)
  //       .orderBy('favUpdatedTime', descending: true)
  //       .snapshots();
  // }

  removeFaverateTask(String taskId) async {
    try {
      await _firestore.collection('tasks').doc(taskId).update({
        'isFaverate': false,
        'favUpdatedTime': FieldValue.serverTimestamp(),
      });
      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  deleteTask(String taskId) async {
    try {
      await _firestore.collection('tasks').doc(taskId).delete();
      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  editTask(String taskId, String taskName) async {
    try {
      print(taskId);
      print(taskName);
      await _firestore.collection('tasks').doc(taskId).update({
        'taskName': taskName,
      });
      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future softDelet(String docId) async {
    try {
      await _firestore.doc(docId).update({"idDelete": true});
      notifyListeners();
    } catch (error) {
      print(error);
    }
  }

  Future<void> createTask(String taskName) async {
    try {
      isLoading = true;
      notifyListeners();
      final user = FirebaseAuth.instance.currentUser;
      print("----------------");
      print(taskName);

      Taskmodel task = Taskmodel(
        userId: user!.uid,
        userEmail: user.email,
        taskName: taskName,
        favUpdatedTime: DateTime.now(),
        createdAt: DateTime.now(),
        idDelete: false,
        isFaverate: false,
      );

      await _firestore
          .collection('tasks')
          .add(
            task.toMap(),
            // {
            // 'taskName': taskName,
            // 'userId': user!.uid,
            // 'userEmail': user.email,
            // 'createdAt': FieldValue.serverTimestamp(),
            // 'isFaverate': false,
            // 'favUpdatedTime': FieldValue.serverTimestamp(),
            // 'idDelete': false,
            // }
          );
      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
