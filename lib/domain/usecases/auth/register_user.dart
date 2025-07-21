import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class RegisterUseCase
    implements UseCase<DataState<UserEntity>, RegisterParams> {
  final UserRepository _userRepository;

  RegisterUseCase(this._userRepository);

  @override
  Future<DataState<UserEntity>> call({RegisterParams? params}) {
    return _userRepository.register(params!.user, params.password);
  }
}

class RegisterParams {
  final UserEntity user;
  final String password;
  RegisterParams(this.user, this.password);
}
