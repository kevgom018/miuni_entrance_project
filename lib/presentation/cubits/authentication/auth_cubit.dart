import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';

class AuthCubit extends HydratedCubit<AuthState> {
  AuthCubit() : super(AuthLoggedOut());

  Future<void> updateUserCredentials({
    String? name,
    String? photoUrl,
    String? email,
    String? password,
    String? phoneNumber,
  }) async {
    if (state is AuthLoggedOut) return;
    var user = (state as AuthLoggedIn).user;
    final bool newName =
        name != null && name != user?.displayName && name.isNotEmpty;
    final bool newPhoto =
        photoUrl != null && photoUrl != user?.photoURL && photoUrl.isNotEmpty;
    final bool newEmail = email != null && email != user?.email;

    Map<String, String> newData = {};

    if (newName && newPhoto) {
      newData['name'] = name;
      newData['photoUrl'] = photoUrl;
      await user?.updateProfile(displayName: name, photoURL: photoUrl);
    } else if (newName) {
      newData['name'] = name;
      await user?.updateDisplayName(name);
    } else if (newPhoto) {
      newData['photoUrl'] = photoUrl;
      await user?.updatePhotoURL(photoUrl);
    }

    if (newEmail) {
      newData['email'] = email;
      await user?.verifyBeforeUpdateEmail(email);
    }

    updatePassword(
      user,
      password,
    ); // TODO: remove this line once UI is ready for password change flow on its own screen

    // TODO: add this once the user has a phone linked to their account
    // if(phoneNumber != null && phoneNumber != user.phoneNumber) {
    //   newData['phone'] = phoneNumber;
    //   await user.updatePhoneNumber(phoneNumber);
    // }

    if (newName || newEmail || newPhoto) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user?.uid)
          .set(newData, SetOptions(merge: true));
    }
    user = FirebaseAuth.instance.currentUser;

    emit(AuthLoggedIn(user: user));
  }

  Future<void> updatePassword(User? user, String? password) async {
    if (state is AuthLoggedOut) return;
    if (password != null && password.isNotEmpty) {
      await user?.updatePassword(password);
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String photoUrl,
  }) async {
    if (state is AuthLoggedIn) return;
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    User user = FirebaseAuth.instance.currentUser!;
    await user.sendEmailVerification();
    await user.updateProfile(displayName: name, photoURL: photoUrl);
    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'name': name,
      'email': email,
      'phone': phone,
      'photoUrl': (photoUrl.isNotEmpty) ? photoUrl : null,
    }, SetOptions(merge: true));
    emit(AuthLoggedIn(user: user));
  }

  Future<void> login({required String email, required String password}) async {
    if (state is AuthLoggedIn) return;
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    emit(AuthLoggedIn(user: FirebaseAuth.instance.currentUser!));
  }

  Future<void> logout() async {
    if (state is AuthLoggedOut) return;
    await FirebaseAuth.instance.signOut();
    emit(AuthLoggedOut());
  }

  Future<void> sendVerificationEmail() async {
    if (state is AuthLoggedOut) return;
    state.user?.sendEmailVerification();
  }

  @override
  AuthState? fromJson(Map<String, dynamic> json) {
    if (json.containsKey('uid')) {
      return AuthLoggedIn(user: FirebaseAuth.instance.currentUser!);
    } else {
      return AuthLoggedOut();
    }
  }

  @override
  Map<String, dynamic>? toJson(AuthState state) {
    if (state is AuthLoggedIn) {
      return {
        'uid': state.user?.uid,
        'email': state.user?.email,
        'name': state.user?.displayName,
        'photoUrl': state.user?.photoURL,
      };
    } else {
      return null;
    }
  }
}
