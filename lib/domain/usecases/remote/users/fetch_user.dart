import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class FetchUserUseCase implements UseCase<DataState<UserEntity>, String> {
  final UserRepository _userRepository;

  FetchUserUseCase(this._userRepository);

  @override
  Future<DataState<UserEntity>> call({String? params}) {
    return _userRepository.fetchUser(params!);
  }
}
