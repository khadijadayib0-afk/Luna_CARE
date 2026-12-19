import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreRepository {
  FirestoreRepository._();

  static final instance = FirestoreRepository._();
  final firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> collection(String name) =>
      firestore.collection(name);

  Stream<QuerySnapshot<Map<String, dynamic>>> stream(String name) {
    return collection(name).snapshots();
  }

  Future<void> add(String collectionName, Map<String, dynamic> data) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    return collection(collectionName).add({
      ...data,
      'createdBy': uid,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> update(
    String collectionName,
    String documentId,
    Map<String, dynamic> data,
  ) {
    return collection(collectionName)
        .doc(documentId)
        .update({...data, 'updatedAt': FieldValue.serverTimestamp()});
  }

  Future<void> delete(String collectionName, String documentId) {
    return collection(collectionName).doc(documentId).delete();
  }
}
