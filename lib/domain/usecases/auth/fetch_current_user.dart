import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/entities/user.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class FetchCurrentUserUseCase implements UseCase<DataState<UserEntity>, void> {
  final UserRepository _userRepository;

  FetchCurrentUserUseCase(this._userRepository);

  @override
  Future<DataState<UserEntity>> call({void params}) {
    return _userRepository.fetchCurrentUser();
  }
}
