import 'package:get_it/get_it.dart';
import 'package:miuni_entrance_project/data/data_sources/local/app_database.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/services_firebase_service.dart';
import 'package:miuni_entrance_project/data/repositories/service_repository_implementation.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';
import 'package:miuni_entrance_project/domain/usecases/delete_all_services.dart';
import 'package:miuni_entrance_project/domain/usecases/get_saved_services.dart';
import 'package:miuni_entrance_project/domain/usecases/get_services.dart';
import 'package:miuni_entrance_project/domain/usecases/remove_service.dart';
import 'package:miuni_entrance_project/domain/usecases/save_service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/theme/theme_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<ThemeCubit>(ThemeCubit());
  sl.registerSingleton<AuthCubit>(AuthCubit());

  sl.registerSingleton<ServicesFirebaseService>(ServicesFirebaseService());
  // sl.registerSingleton<AppDatabase>(AppDatabase());
  sl.registerSingleton<ServiceRepository>(ServiceRepositoryImpl(sl()));

  sl.registerSingleton<GetServicesUseCase>(GetServicesUseCase(sl()));
  sl.registerFactory<RemoteServicesBloc>(() => RemoteServicesBloc(sl()));
  sl.registerSingleton<SaveServiceUseCase>(SaveServiceUseCase(sl()));
  sl.registerSingleton<RemoveServiceUseCase>(RemoveServiceUseCase(sl()));
  sl.registerSingleton<DeleteAllServicesUseCase>(
    DeleteAllServicesUseCase(sl()),
  );
  sl.registerSingleton<GetSavedServicesUseCase>(GetSavedServicesUseCase(sl()));
}
