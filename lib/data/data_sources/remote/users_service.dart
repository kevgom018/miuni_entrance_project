import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/firebase_service.dart';
import 'package:miuni_entrance_project/data/models/user.dart';

class UsersService {
  late final FirebaseService _firebase;
  UsersService(this._firebase);

  Future<DataState<UserModel>> register(UserModel user, String password) {
    return _firebase.signUpWithEmailAndPassword(user, password);
  }

  Future<DataState<UserModel>> login(String email, String password) async {
    return _firebase.logInWithEmailAndPassword(email, password);
  }

  Future<DataState<void>> logout() {
    return _firebase.logOut();
  }

  Future<DataState<UserModel>> fetchCurrentUser() {
    return _firebase.fetchCurrentUser();
  }

  Future<DataState<UserModel>> fetchUser(String email) async {
    final userData = await _firebase.fetchByQuery('users', 'email', email);
    if (userData is DataSuccess) {
      final user = userData.data!.docs[0].data();
      return DataSuccess(
        data: UserModel.fromJson(
          user..addAll({'id': userData.data!.docs[0].id}),
        ),
      );
    } else if (userData is DataFailed) {
      return DataFailed(exception: userData.exception);
    }
    return DataFailed(exception: Exception('Fetching User failed.'));
  }

  Future<DataState<List<UserModel>>> fetchUsers() async {
    final usersData = await _firebase.fetchAll('users');

    if (usersData is DataFailed) {
      return DataFailed(exception: usersData.exception);
    } else if (usersData is DataSuccess) {
      return DataSuccess(
        data: usersData.data!.docs.map((doc) {
          final user = doc.data()..addAll({'id': doc.id});
          return UserModel.fromJson(user);
        }).toList(),
      );
    }
    return DataFailed(exception: Exception('Fetching Users failed.'));
  }

  Future<DataState<UserModel>> updateUser(UserModel user) async {
    final data = await _firebase.updateCurrentUser(user);
    if (data is DataSuccess) {
      return DataSuccess(data: user);
    } else {
      return DataFailed(exception: data.exception);
    }
  }

  Future<DataState<void>> updatePassword(String password) {
    return _firebase.updatePassword(password);
  }

  Future<DataState<void>> sendVerificationEmail() {
    return _firebase.sendVerificationEmail();
  }

  Future<DataState<void>> deleteUser(String userId) {
    return _firebase.delete('users', userId);
  }
}
