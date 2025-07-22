import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/models/user.dart';

class FirebaseService {
  late final FirebaseFirestore _firestore;
  late final FirebaseAuth _auth;
  FirebaseService() {
    _firestore = FirebaseFirestore.instance;
    _auth = FirebaseAuth.instance;
  }

  // Auth methods
  Future<DataState<UserModel>> signUpWithEmailAndPassword(
    UserModel user,
    String password,
  ) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: user.email,
        password: password,
      );
      await _auth.currentUser!.sendEmailVerification();

      await _auth.currentUser!.updateProfile(
        displayName: user.name,
        photoURL: user.photoUrl,
      );
      // We use set to create a user document with their specific uid
      await set('users', {
        'id': _auth.currentUser!.uid,
        'name': user.name,
        'email': user.email,
        'phone': user.phone,
        'verified': user.verified,
        'photoUrl': user.photoUrl,
      });

      final UserModel result = UserModel(
        id: _auth.currentUser!.uid,
        name: _auth.currentUser!.displayName!,
        email: _auth.currentUser!.email!,
        phone: user.phone,
        verified: _auth.currentUser!.emailVerified,
        photoUrl: _auth.currentUser?.photoURL,
      );

      return DataSuccess(data: result);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<UserModel>> logInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return fetchCurrentUser();
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> logOut() async {
    try {
      await _auth.signOut();
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<UserModel>> fetchCurrentUser() async {
    try {
      final doc = await get('users', _auth.currentUser!.uid);
      final UserModel user = UserModel(
        id: _auth.currentUser!.uid,
        name: _auth.currentUser!.displayName!,
        email: _auth.currentUser!.email!,
        phone: doc.data!
            .data()?['phone'], // We get the phone like this because we cant save it to the account right now
        verified: _auth.currentUser!.emailVerified,
        photoUrl: _auth.currentUser?.photoURL,
      );
      // Check if verified status has changed and update firestore it if it has
      if (doc.data!.data()?['verified'] != user.verified) {
        await update('users', {'id': user.id, 'verified': user.verified});
      }
      return DataSuccess(data: user);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> updateCurrentUser(UserModel user) async {
    try {
      await _auth.currentUser!.updateProfile(
        displayName: user.name,
        photoURL: user.photoUrl,
      );
      if (user.email != _auth.currentUser!.email) {
        await _auth.currentUser!.verifyBeforeUpdateEmail(user.email);
      }
      await update('users', {
        'id': _auth.currentUser!.uid,
        'name': user.name,
        'email': user.email,
        'phone': user.phone,
        'verified': _auth.currentUser!.emailVerified,
        'photoUrl': user.photoUrl,
      });
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> updatePassword(String password) async {
    try {
      await _auth.currentUser!.updatePassword(password);
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  Future<DataState<void>> sendVerificationEmail() async {
    try {
      await _auth.currentUser!.sendEmailVerification();
      return DataSuccess(data: null);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  // Firestore methods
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
      late final QuerySnapshot<Map<String, dynamic>> docs;
      if (field == 'name') {
        // TODO: make this better so it gets services whose name contains the value
        docs = await _firestore
            .collection(collection)
            .where(field, isEqualTo: value)
            .get();
      } else {
        docs = await _firestore
            .collection(collection)
            .where(field, isEqualTo: value)
            .get();
      }
      return DataSuccess(data: docs);
    } on Exception catch (e) {
      return DataFailed(exception: e);
    }
  }

  // This method is useful because it allows us to create a document with a specific ID like for the users table
  Future<DataState<void>> set(String collection, dynamic data) async {
    try {
      await _firestore
          .collection(collection)
          .doc(data['id'])
          .set(data..remove('id'), SetOptions(merge: true));
      return DataSuccess(data: null);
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
