import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class FetchUsersUseCase implements UseCase<DataState<List<UserEntity>>, void> {
  final UserRepository _userRepository;

  FetchUsersUseCase(this._userRepository);

  @override
  Future<DataState<List<UserEntity>>> call({void params}) {
    return _userRepository.fetchUsers();
  }
}
