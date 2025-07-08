import 'package:get_it/get_it.dart';
import 'package:miuni_entrance_project/presentation/blocs/theme_cubit.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<ThemeCubit>(ThemeCubit());
}
