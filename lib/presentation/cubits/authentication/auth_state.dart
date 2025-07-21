import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthState {
  User? user;
  AuthState({this.user});
}

class AuthLoggedIn extends AuthState {
  AuthLoggedIn({required super.user});
}

class AuthLoggedOut extends AuthState {}
