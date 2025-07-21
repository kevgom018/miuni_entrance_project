import 'package:bloc/bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/models/user.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/Users/fetch_User.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_state.dart';

class UserViewerCubit extends Cubit<UserViewerState> {
  final FetchUserUseCase _fetchUserUseCase;
  // TODO: use this cubit to view others and your own profiles

  UserViewerCubit(this._fetchUserUseCase) : super(UserViewerIdle());

  Future<void> fetchUser(String email) async {
    final dataState = await _fetchUserUseCase(params: email);
    if (dataState is DataSuccess) {
      emit(UserViewerActive(user: UserModel.fromEntity(dataState.data!)));
    } else {
      emit(UserViewerIdle());
    }
  }
}
