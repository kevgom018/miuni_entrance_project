import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/firebase_service.dart';
import 'package:miuni_entrance_project/firebase_options.dart';
import 'package:miuni_entrance_project/injection_container.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_cubit.dart';

void main() {
  test('Viewer cubit fetches user', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDependencies();

    final cubit = sl<UserViewerCubit>();
    await cubit.fetchAndWatchUser('kevgom@icloud.com');
    expect(cubit.state.user, isNotNull);
  });
  test("Fetching works", () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseService firebase = FirebaseService();
    final field = 'email';
    final value = 'kevgom@icloud.com';
    final userData = await firebase.fetchByQuery('users', field, value);
    expect(userData.data!.docs[0].data()[field], value);
  });
}
