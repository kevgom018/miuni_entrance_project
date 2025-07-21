import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/core/usecase/usecase.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';

class SendVerificationEmailUseCase implements UseCase<DataState<void>, void> {
  final UserRepository _userRepository;

  SendVerificationEmailUseCase(this._userRepository);

  @override
  Future<DataState<void>> call({void params}) {
    return _userRepository.sendVerificationEmail();
  }
}
