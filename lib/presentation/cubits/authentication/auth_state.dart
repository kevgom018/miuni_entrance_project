import 'package:miuni_entrance_project/data/models/user.dart';

abstract class AuthState {
  UserModel? user;
  String? reason;
  AuthState({this.user, this.reason});
}

class AuthLoggedIn extends AuthState {
  AuthLoggedIn({required super.user});
}

class AuthLoggedOut extends AuthState {
  AuthLoggedOut({required super.reason});
}
