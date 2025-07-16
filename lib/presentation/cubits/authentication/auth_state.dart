import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthState {
  User? user;
  AuthState({this.user});
}

class UserInfo {
  String? name;
  String? email;
  String? password;
  String? phoneNumber;
  String? photoUrl;
  UserInfo({
    this.name,
    this.email,
    this.password,
    this.phoneNumber,
    this.photoUrl,
  });
} // TODO: use this class

class AuthLoggedIn extends AuthState {
  // late UserInfo info;
  // User user;// = FirebaseAuth.instance.currentUser!;
  AuthLoggedIn({required super.user});
}

class AuthLoggedOut extends AuthState {}
