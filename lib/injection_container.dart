import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:miuni_entrance_project/data/data_sources/local/app_database.dart';
import 'package:miuni_entrance_project/data/data_sources/remote/services_firebase_service.dart';
import 'package:miuni_entrance_project/data/repositories/service_repository_implementation.dart';
import 'package:miuni_entrance_project/domain/repositories/service_repository.dart';
import 'package:miuni_entrance_project/domain/usecases/local/remove_all_services.dart';
import 'package:miuni_entrance_project/domain/usecases/local/get_saved_services.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/create_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/delete_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/fetch_services.dart';
import 'package:miuni_entrance_project/domain/usecases/local/remove_service.dart';
import 'package:miuni_entrance_project/domain/usecases/local/save_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/rate_service.dart';
import 'package:miuni_entrance_project/domain/usecases/remote/update_service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/theme/theme_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  final Box<Map> servicesBox = await Hive.openBox(
    'services',
  );
  sl.registerSingleton<ThemeCubit>(ThemeCubit());
  sl.registerSingleton<AuthCubit>(AuthCubit());

  sl.registerSingleton<ServicesFirebaseService>(ServicesFirebaseService());
  sl.registerSingleton<AppDatabase>(AppDatabase(servicesBox: servicesBox));
  sl.registerSingleton<ServiceRepository>(ServiceRepositoryImpl(sl(), sl()));

  sl.registerSingleton<CreateServiceUseCase>(CreateServiceUseCase(sl()));
  sl.registerSingleton<FetchServicesUseCase>(FetchServicesUseCase(sl()));
  sl.registerSingleton<DeleteServiceUseCase>(DeleteServiceUseCase(sl()));
  sl.registerSingleton<UpdateServiceUseCase>(UpdateServiceUseCase(sl()));
  sl.registerSingleton<RateServiceUseCase>(RateServiceUseCase(sl()));
  sl.registerFactory<RemoteServicesBloc>(
    () => RemoteServicesBloc(sl(), sl(), sl(), sl(), sl()),
  );
  sl.registerSingleton<SaveServiceUseCase>(SaveServiceUseCase(sl()));
  sl.registerSingleton<RemoveServiceUseCase>(RemoveServiceUseCase(sl()));
  sl.registerSingleton<RemoveAllServicesUseCase>(
    RemoveAllServicesUseCase(sl()),
  );
  sl.registerSingleton<GetSavedServicesUseCase>(GetSavedServicesUseCase(sl()));

  sl.registerFactory<LocalServicesBloc>(
    () => LocalServicesBloc(sl(), sl(), sl(), sl()),
  );
}
