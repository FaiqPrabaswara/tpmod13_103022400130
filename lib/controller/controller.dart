import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  Stream<QuerySnapshot> StreamUsers() {
    return users.snapshots();
  }

  Future<void> createUsers(String name, String description) async {
    await users.add({
      'name': name,
      'description': description,
    });
  }
}