import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/users_service.dart';
import 'package:miuni_entrance_project/data/models/user.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UsersService usersService;

  UserRepositoryImpl(this.usersService);

  @override
  Future<DataState<UserModel>> register(UserEntity user, String password) {
    return usersService.register(UserModel.fromEntity(user), password);
  }

  @override
  Future<DataState<UserModel>> login(String email, String password) {
    return usersService.login(email, password);
  }

  @override
  Future<DataState<void>> logout() {
    return usersService.logout();
  }

  @override
  Future<DataState<UserModel>> fetchCurrentUser() {
    return usersService.fetchCurrentUser();
  }

  @override
  Future<DataState<List<UserModel>>> fetchUsers() {
    return usersService.fetchUsers();
  }

  @override
  Future<DataState<UserModel>> fetchUser(String email) {
    return usersService.fetchUser(email);
  }

  @override
  Future<DataState<UserModel>> updateUser(UserEntity user) {
    return usersService.updateUser(UserModel.fromEntity(user));
  }

  @override
  Future<DataState<void>> updatePassword(String password) {
    return usersService.updatePassword(password);
  }

  @override
  Future<DataState<void>> sendVerificationEmail() {
    return usersService.sendVerificationEmail();
  }

  @override
  Future<DataState<void>> deleteUser(UserEntity user) {
    return usersService.deleteUser(user.id);
  }
}
