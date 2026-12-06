import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  // Referensi ke collection 'users' di Cloud Firestore
  final CollectionReference _usersCollection =
      FirebaseFirestore.instance.collection('users');

  // Mengambil semua data users secara real-time (Read)
  Stream<QuerySnapshot> StreamUsers() {
    return _usersCollection
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // Menambahkan data user baru ke database (Create)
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
}