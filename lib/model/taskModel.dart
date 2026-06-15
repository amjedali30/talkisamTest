import 'package:cloud_firestore/cloud_firestore.dart';

class Taskmodel {
  late String taskName;
  late String userId;
  String? userEmail;
  DateTime? createdAt;
  late bool isFaverate;
  DateTime? favUpdatedTime;
  late bool idDelete;

  Taskmodel({
    required this.userId,
    this.userEmail,
    required this.taskName,
    required this.favUpdatedTime,
    required this.createdAt,
    required this.idDelete,
    required this.isFaverate,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userEmail': userEmail,
      'createdAt': createdAt,
      'isFaverate': isFaverate,
      'favUpdatedTime': favUpdatedTime,
      'idDelete': idDelete,
      'taskName': taskName,
    };
  }

  // Taskmodel.fromMap(Map<String, dynamic> map);
  factory Taskmodel.fromMap(Map<String, dynamic> map, documentId) {
    return Taskmodel(
      userId: map['userId'] ?? "",
      userEmail: map['userEmail'] ?? "",
      taskName: map['taskName'] ?? "",
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : null,

      //  (map['createdAt'] as Timestamp).toDate(),
      favUpdatedTime:
          //  (map['favUpdatedTime'] as Timestamp).toDate(),
          map['favUpdatedTime'] != null
          ? (map['favUpdatedTime'] as Timestamp).toDate()
          : null,
      //  map['favUpdatedTime'] as DateTime?,
      idDelete: map['idDelete'] ?? false,
      isFaverate: map['isFaverate'] ?? false,
    );
  }
}
