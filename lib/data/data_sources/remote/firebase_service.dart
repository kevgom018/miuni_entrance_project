import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';

class FirebaseService {
  late final FirebaseFirestore _firestore;
  late final FirebaseAuth _auth;
  FirebaseService() {
    _firestore = FirebaseFirestore.instance;
    _auth = FirebaseAuth.instance;
  }

  Future<DataState<DocumentReference>> create(
    String collection,
    dynamic data,
  ) async {
    try {
      final doc = await _firestore
          .collection(collection)
          .add(data..remove('id'));
      return DataSuccess(data: doc);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<DocumentSnapshot<Map<String, dynamic>>>> get(
    String collection,
    String id,
  ) async {
    try {
      final doc = await _firestore.collection(collection).doc(id).get();
      return DataSuccess(data: doc);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<QuerySnapshot<Map<String, dynamic>>>> fetchByQuery(
    String collection,
    String field,
    dynamic value,
  ) async {
    try {
      final docs = await _firestore
          .collection(collection)
          .where(field, isEqualTo: value)
          .get();
      return DataSuccess(data: docs);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> update(String collection, dynamic data) async {
    try {
      await _firestore
          .collection(collection)
          .doc(data['id'])
          .update(data..remove('id'));
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> delete(String collection, String id) async {
    try {
      await _firestore.collection(collection).doc(id).delete();
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<QuerySnapshot<Map<String, dynamic>>>> fetchAll(
    String collection,
  ) async {
    try {
      final docs = await _firestore.collection(collection).get();
      return DataSuccess(data: docs);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }
}
