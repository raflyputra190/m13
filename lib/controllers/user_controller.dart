import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  // Referensi ke collection 'users' di Cloud Firestore
  final CollectionReference _usersCollection =
      FirebaseFirestore.instance.collection('users');

  // READ: Mengambil semua data users secara real-time
  Stream<QuerySnapshot> StreamUsers() {
    return _usersCollection
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // CREATE: Menambahkan data user baru ke database
  Future<void> createUsers({
    required String name,
    required String description,
  }) async {
    await _usersCollection.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  // UPDATE: Mengubah data user berdasarkan document ID
  Future<void> updateUser(String id, String name, String description) {
    return _usersCollection.doc(id).update({
      'name': name,
      'description': description,
    });
  }

  // DELETE: Menghapus document user berdasarkan ID
  Future<void> deleteUser(String id) {
    return _usersCollection.doc(id).delete();
  }
}