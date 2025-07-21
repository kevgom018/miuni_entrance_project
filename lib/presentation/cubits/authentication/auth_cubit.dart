import 'package:miuni_entrance_project/core/resources/data_state.dart';
import 'package:miuni_entrance_project/data/models/user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/login_user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/logout_user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/register_user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/send_verification_email.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/update_user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/update_password.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/fetch_current_user.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';

class AuthCubit extends HydratedCubit<AuthState> {
  final LogInUseCase _logInUseCase;
  final LogOutUseCase _logOutUseCase;
  final RegisterUseCase _registerUseCase;
  final UpdateUserUseCase _updateUserUseCase;
  final UpdatePasswordUseCase _updatePasswordUseCase;
  final FetchCurrentUserUseCase _fetchCurrentUserUseCase;
  final SendVerificationEmailUseCase _sendVerificationEmailUseCase;

  AuthCubit(
    this._logInUseCase,
    this._logOutUseCase,
    this._registerUseCase,
    this._updateUserUseCase,
    this._updatePasswordUseCase,
    this._fetchCurrentUserUseCase,
    this._sendVerificationEmailUseCase,
  ) : super(AuthLoggedOut(reason: 'initial'));

  Future<void> login({required String email, required String password}) async {
    if (state is AuthLoggedIn) return;
    final result = await _logInUseCase(params: LogInParams(email, password));
    if (result is DataSuccess) {
      emit(AuthLoggedIn(user: UserModel.fromEntity(result.data!)));
    } else if (result is DataFailed) {
      // TODO: maybe add a new state for errors
      emit(AuthLoggedOut(reason: result.exception.toString()));
    }
  }

  Future<void> logout() async {
    if (state is AuthLoggedOut) return;
    final result = await _logOutUseCase();
    if (result is DataSuccess) {
      emit(AuthLoggedOut(reason: 'user logged out'));
    }
  }

  Future<void> fetchCurrentUser() async {
    if (state is AuthLoggedOut) return;
    final result = await _fetchCurrentUserUseCase();
    if (result is DataSuccess) {
      emit(AuthLoggedIn(user: UserModel.fromEntity(result.data!)));
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    String? photoUrl,
  }) async {
    if (state is AuthLoggedIn) return;
    final user = UserModel(
      id: '', // This is set automatically by the server
      name: name,
      email: email,
      verified: false,
      phone: phone,
      photoUrl: photoUrl,
    );
    final result = await _registerUseCase(
      params: RegisterParams(user, password),
    );
    if (result is DataSuccess) {
      emit(AuthLoggedIn(user: UserModel.fromEntity(result.data!)));
    } else if (result is DataFailed) {
      emit(AuthLoggedOut(reason: result.exception.toString()));
    }
  }

  Future<void> updatePassword(String? password) async {
    if (state is AuthLoggedOut) return;
    if (password != null && password.isNotEmpty) {
      await _updatePasswordUseCase(params: password);
    }
  }

  Future<void> updateUserCredentials({
    String? name,
    String? email,
    String? password,
    String? phoneNumber,
    String? photoUrl,
  }) async {
    if (state is AuthLoggedOut) return;

    final UserModel newUser = UserModel(
      id: state.user!.id,
      name: name ?? state.user!.name,
      email: email ?? state.user!.email,
      verified: state.user!.verified,
      phone: phoneNumber ?? state.user!.phone,
      photoUrl: photoUrl,
    );

    final result = await _updateUserUseCase(params: newUser);
    if (result is DataSuccess) {
      if (password != null && password.isNotEmpty) {
        await updatePassword(password);
      }
      emit(AuthLoggedIn(user: UserModel.fromEntity(result.data!)));
    }
  }

  Future<void> sendVerificationEmail() async {
    if (state is AuthLoggedOut) return;
    await _sendVerificationEmailUseCase();
  }

  @override
  AuthState? fromJson(Map<String, dynamic> json) {
    if (json.containsKey('id')) {
      return AuthLoggedIn(user: UserModel.fromJson(json));
    } else {
      return AuthLoggedOut(reason: 'initial');
    }
  }

  @override
  Map<String, dynamic>? toJson(AuthState state) {
    if (state is AuthLoggedIn) {
      return {
        'id': state.user?.id,
        'name': state.user?.name,
        'email': state.user?.email,
        'phone': state.user?.phone,
        'verified': state.user?.verified,
        'photoUrl': state.user?.photoUrl,
      };
    } else {
      return null;
    }
  }
}
