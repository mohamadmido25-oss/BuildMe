import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Generic method to sync data to a user-specific collection
  Future<void> syncData({
    required String userId,
    required String collection,
    required String docId,
    required Map<String, dynamic> data,
  }) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection(collection)
        .doc(docId)
        .set(data, SetOptions(merge: true));
  }

  // Method to fetch all documents from a collection for a user
  Future<List<Map<String, dynamic>>> fetchData({
    required String userId,
    required String collection,
  }) async {
    final snapshot = await _db
        .collection('users')
        .doc(userId)
        .collection(collection)
        .get();

    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  // Delete a document
  Future<void> deleteData({
    required String userId,
    required String collection,
    required String docId,
  }) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection(collection)
        .doc(docId)
        .delete();
  }
}
