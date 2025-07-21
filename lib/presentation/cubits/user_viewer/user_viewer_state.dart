import 'package:miuni_entrance_project/data/models/user.dart';

abstract class UserViewerState {
  final UserModel? user;
  UserViewerState({this.user});
}

class UserViewerIdle extends UserViewerState {}

class UserViewerActive extends UserViewerState {
  UserViewerActive({required super.user});
}
