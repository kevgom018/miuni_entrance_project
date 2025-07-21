import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class LogInUseCase implements UseCase<DataState<UserEntity>, LogInParams> {
  final UserRepository _userRepository;

  LogInUseCase(this._userRepository);

  @override
  Future<DataState<UserEntity>> call({LogInParams? params}) {
    return _userRepository.login(params!.email, params.password);
  }
}

class LogInParams {
  final String email;
  final String password;
  LogInParams(this.email, this.password);
}
