import 'package:bloc/bloc.dart';
import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/models/user.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/Users/fetch_User.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_state.dart';

class UserViewerCubit extends Cubit<UserViewerState> {
  final FetchUserUseCase _fetchUserUseCase;

  UserViewerCubit(this._fetchUserUseCase) : super(UserViewerIdle());

  void watchUser(UserModel user) {
    emit(UserViewerActive(user: user));
  }

  Future<void> fetchAndWatchUser(String id) async {
    final dataState = await _fetchUserUseCase(params: id);
    if (dataState is DataSuccess) {
      watchUser(UserModel.fromEntity(dataState.data!));
    } else {
      emit(UserViewerIdle());
    }
  }
}
