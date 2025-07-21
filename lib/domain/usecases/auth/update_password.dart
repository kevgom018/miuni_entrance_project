import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class UpdatePasswordUseCase implements UseCase<DataState<void>, String> {
  final UserRepository _userRepository;

  UpdatePasswordUseCase(this._userRepository);

  @override
  Future<DataState<void>> call({String? params}) {
    return _userRepository.updatePassword(params!);
  }
}
