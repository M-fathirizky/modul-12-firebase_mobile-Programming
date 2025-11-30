import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // Referensi ke koleksi 'users' di database
  final CollectionReference users = FirebaseFirestore.instance.collection('users');

  // StreamUsers() -> Mengambil data secara real-time
  Stream<QuerySnapshot> streamUsers() {
    // orderByKey opsional, bisa dihapus jika ingin urutan default
    return users.orderBy('timestamp', descending: true).snapshots();
  }

  // createUsers() -> Menambah data baru
  Future<void> createUsers({required String name, required String description}) {
    return users.add({
      'name': name,
      'description': description,
      'timestamp': FieldValue.serverTimestamp(), // Agar kita bisa urutkan berdasarkan waktu
    });
  }
}