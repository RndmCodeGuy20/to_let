import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:to_let/design_system/app_theme.dart';
import 'package:to_let/features/board/screens/kanban.dart';

import '../design_system/material/theme_context.dart';
import '../design_system/preview.dart';
import '../features/capture/presentation/screens/capture_screen.dart';
import '../features/capture/presentation/bloc/capture_bloc.dart';
import '../features/splash/splash_screen.dart';
import 'di.dart';

// ============================================================================
// ROUTE DEFINITIONS
// ============================================================================
enum AppRoutes {
  splash('/'),
  home('/home'),
  dashboard('/dashboard'),
  designSystem('/design-system'),
  capture('/capture'),
  propertyDetail('/property/:id'),
  profile('/profile'),
  settings('/settings');

  final String path;
  const AppRoutes(this.path);
}

// ============================================================================
// ROUTER CONFIGURATION
// ============================================================================
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash.path,
  routes: [
    GoRoute(
      path: AppRoutes.splash.path,
      name: AppRoutes.splash.name,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.home.path,
      name: AppRoutes.home.name,
      builder: (context, state) => const KanbanPage(),
    ),
    GoRoute(
      path: AppRoutes.designSystem.path,
      name: AppRoutes.designSystem.name,
      builder: (context, state) => const ThemePreviewPage(),
    ),
    GoRoute(
      path: AppRoutes.capture.path,
      name: AppRoutes.capture.name,
      builder: (context, state) => BlocProvider(
        create: (context) => sl<CaptureBloc>(),
        child: const CaptureScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.propertyDetail.path,
      name: AppRoutes.propertyDetail.name,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return extra['builder'](context);
      },
    ),
  ],
  errorBuilder: (context, state) => const NotFoundPage(),
);

// ============================================================================
// NOT FOUND PAGE
// ============================================================================
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Scaffold(
      backgroundColor: tokens.surface.lowest,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 120,
              color: DesignSystem.error.shade500,
            ),
            const SizedBox(height: 24),
            Text(
              '404',
              style: TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: tokens.text.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Page Not Found',
              style: TextStyle(fontSize: 24, color: tokens.text.secondary),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: tokens.surface.base,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
              onPressed: () => context.go(AppRoutes.home.path),
              icon: const Icon(Icons.home),
              label: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}
