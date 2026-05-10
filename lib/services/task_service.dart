import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'tasks';

  Stream<List<TaskModel>> getTasks(String userId) {
    return _firestore
        .collection(_collection)
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> addTask(TaskModel task) async {
    try {
      await _firestore.collection(_collection).add(task.toMap());
    } catch (e) {
      throw 'Failed to add task. Please try again.';
    }
  }

  Future<void> updateTask(TaskModel task) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(task.id)
          .update(task.toMap());
    } catch (e) {
      throw 'Failed to update task. Please try again.';
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _firestore.collection(_collection).doc(taskId).delete();
    } catch (e) {
      throw 'Failed to delete task. Please try again.';
    }
  }

  Future<void> toggleTaskCompletion(TaskModel task) async {
    try {
      await _firestore.collection(_collection).doc(task.id).update({
        'isCompleted': !task.isCompleted,
      });
    } catch (e) {
      throw 'Failed to update task status. Please try again.';
    }
  }
}
