import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';

abstract class UserRepository {
  Future<DataState<UserEntity>> register(UserEntity user, String password);

  Future<DataState<UserEntity>> login(String email, String password);

  Future<DataState<void>> logout();

  Future<DataState<UserEntity>> fetchCurrentUser();

  Future<DataState<UserEntity>> fetchUser(String email);

  Future<DataState<List<UserEntity>>> fetchUsers();

  Future<DataState<UserEntity>> updateUser(UserEntity user);

  Future<DataState<void>> updatePassword(String password);

  Future<DataState<void>> sendVerificationEmail();

  Future<DataState<void>> deleteUser(UserEntity user);
}
