import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class UpdateUserUseCase implements UseCase<DataState<UserEntity>, UserEntity> {
  final UserRepository _userRepository;

  UpdateUserUseCase(this._userRepository);

  @override
  Future<DataState<UserEntity>> call({UserEntity? params}) {
    return _userRepository.updateUser(params!);
  }
}
