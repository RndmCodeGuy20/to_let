import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_let/app/router.dart';
import 'package:to_let/app/cubit/theme_cubit.dart';
import 'package:to_let/design_system/app_theme.dart';

class ToLetApp extends StatelessWidget {
  const ToLetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp.router(
            title: 'To Let',
            routerConfig: appRouter,
            theme: ThemeData(
              brightness: state.mode == AppThemeMode.dark
                  ? Brightness.dark
                  : Brightness.light,
              scaffoldBackgroundColor: state.tokens.surface.lowest,
            ),
          );
        },
      ),
    );
  }
}
