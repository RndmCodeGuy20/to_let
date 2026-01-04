import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_let/design_system/app_theme.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit()
    : super(ThemeState(mode: AppThemeMode.system, tokens: DSTokens.light()));

  void setThemeMode(AppThemeMode mode) {
    final tokens = mode == AppThemeMode.dark
        ? DSTokens.dark()
        : DSTokens.light();

    emit(state.copyWith(mode: mode, tokens: tokens));
  }

  void toggleTheme() {
    final newMode = state.mode == AppThemeMode.light
        ? AppThemeMode.dark
        : AppThemeMode.light;
    setThemeMode(newMode);
  }
}
