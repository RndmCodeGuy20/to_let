import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/cubit/theme_cubit.dart';
import '../app_theme.dart';

extension ThemeContext on BuildContext {
  DSTokens get tokens => watch<ThemeCubit>().state.tokens;
  AppThemeMode get themeMode => watch<ThemeCubit>().state.mode;
}
