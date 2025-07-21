import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class DeleteUserUseCase implements UseCase<DataState<void>, UserEntity> {
  final UserRepository _userRepository;

  DeleteUserUseCase(this._userRepository);

  @override
  Future<DataState<void>> call({UserEntity? params}) {
    return _userRepository.deleteUser(params!);
  }
}
