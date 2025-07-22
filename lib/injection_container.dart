import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:miuni_entrance_project/data/data_sources/local/app_database.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/firebase_service.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/services_service.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/users_service.dart';
import 'package:miuni_entrance_project/data/repositories/service_repository_implementation.dart';
import 'package:miuni_entrance_project/data/repositories/user_repository_implementation.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';
import 'package:miuni_entrance_project/domain/repositories/user_repository.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/fetch_current_user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/login_user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/logout_user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/register_user.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/send_verification_email.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/update_password.dart';
import 'package:miuni_entrance_project/domain/usecases/auth/update_user.dart';
import 'package:miuni_entrance_project/domain/usecases/local/remove_all_services.dart';
import 'package:miuni_entrance_project/domain/usecases/local/get_saved_services.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/Users/fetch_User.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/create_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/delete_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/fetch_filtered_services.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/fetch_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/fetch_services.dart';
import 'package:miuni_entrance_project/domain/usecases/local/remove_service.dart';
import 'package:miuni_entrance_project/domain/usecases/local/save_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/rate_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/services/update_service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/service/service_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/theme/theme_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_cubit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:miuni_entrance_project/firebase_options.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      (await getApplicationDocumentsDirectory()).path,
    ),
  );

  await Hive.initFlutter();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final Box<Map> servicesBox = await Hive.openBox('services');

  sl.registerSingleton<FirebaseService>(FirebaseService());

  sl.registerSingleton<GenerationCubit>(GenerationCubit());

  sl.registerSingleton<ThemeCubit>(ThemeCubit());

  sl.registerSingleton<UsersService>(UsersService(sl()));
  sl.registerSingleton<UserRepository>(UserRepositoryImpl(sl()));
  sl.registerSingleton<FetchCurrentUserUseCase>(FetchCurrentUserUseCase(sl()));
  sl.registerSingleton<LogInUseCase>(LogInUseCase(sl()));
  sl.registerSingleton<LogOutUseCase>(LogOutUseCase(sl()));
  sl.registerSingleton<RegisterUseCase>(RegisterUseCase(sl()));
  sl.registerSingleton<SendVerificationEmailUseCase>(
    SendVerificationEmailUseCase(sl()),
  );
  sl.registerSingleton<UpdateUserUseCase>(UpdateUserUseCase(sl()));
  sl.registerSingleton<UpdatePasswordUseCase>(UpdatePasswordUseCase(sl()));
  sl.registerSingleton<AuthCubit>(
    AuthCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl()),
  );

  sl.registerSingleton<FetchUserUseCase>(FetchUserUseCase(sl()));
  sl.registerSingleton<UserViewerCubit>(UserViewerCubit(sl()));

  sl.registerSingleton<ServicesService>(ServicesService(sl()));
  sl.registerSingleton<AppDatabase>(AppDatabase(servicesBox));
  sl.registerSingleton<ServiceRepository>(ServiceRepositoryImpl(sl(), sl()));

  sl.registerSingleton<FetchServicesUseCase>(FetchServicesUseCase(sl()));
  sl.registerSingleton<FetchFilteredServicesUseCase>(
    FetchFilteredServicesUseCase(sl()),
  );
  sl.registerSingleton<RemoteServicesBloc>(RemoteServicesBloc(sl(), sl()));

  sl.registerSingleton<CreateServiceUseCase>(CreateServiceUseCase(sl()));
  sl.registerSingleton<FetchServiceUseCase>(FetchServiceUseCase(sl()));
  sl.registerSingleton<DeleteServiceUseCase>(DeleteServiceUseCase(sl()));
  sl.registerSingleton<UpdateServiceUseCase>(UpdateServiceUseCase(sl()));
  sl.registerSingleton<RateServiceUseCase>(RateServiceUseCase(sl()));
  sl.registerSingleton<ServiceCubit>(
    ServiceCubit(sl(), sl(), sl(), sl(), sl()),
  );

  sl.registerSingleton<SaveServiceUseCase>(SaveServiceUseCase(sl()));
  sl.registerSingleton<RemoveServiceUseCase>(RemoveServiceUseCase(sl()));
  sl.registerSingleton<RemoveAllServicesUseCase>(
    RemoveAllServicesUseCase(sl()),
  );
  sl.registerSingleton<GetSavedServicesUseCase>(GetSavedServicesUseCase(sl()));
  sl.registerSingleton<LocalServicesBloc>(
    LocalServicesBloc(sl(), sl(), sl(), sl()),
  );
}
