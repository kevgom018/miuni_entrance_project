import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'theme_state.dart';

class ThemeCubit extends HydratedCubit<ThemeState> {
  ThemeCubit() : super(DarkThemeState());

  void setTheme(ThemeMode themeMode) {
    if (themeMode == ThemeMode.dark) {
      emit(DarkThemeState());
    } else {
      emit(LightThemeState());
    }
  }

  @override
  ThemeState? fromJson(Map<String, dynamic> json) {
    return json['themeMode'] == 'dark' ? DarkThemeState() : LightThemeState();
  }

  @override
  Map<String, dynamic>? toJson(ThemeState state) {
    return {'themeMode': state is DarkThemeState ? 'dark' : 'light'};
  }
}
