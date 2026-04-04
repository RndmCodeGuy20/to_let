import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../design_system/components/app_toast.dart';
import '../../../design_system/material/theme_context.dart';
import '../../../app/di.dart';
import '../../../core/repositories/property_repository.dart';
import '../bloc/board_bloc.dart';
import '../bloc/board_event.dart';
import '../bloc/board_state.dart';
import '../widgets/kanban_board.dart';
import '../widgets/floating_bottom_bar.dart';

class KanbanPage extends StatelessWidget {
  const KanbanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          BoardBloc(repository: sl<PropertyRepository>())
            ..add(const BoardStarted()),
      child: Scaffold(
        backgroundColor: context.tokens.surface.high,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: context.tokens.surface.high,
          title: Text(
            'Board',
            style: TextStyle(
              fontFamily: 'gilroy',
              color: context.tokens.text.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            BlocBuilder<BoardBloc, BoardState>(
              builder: (context, state) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(right: 8),
                  child: IconButton(
                    icon: AnimatedRotation(
                      turns: state.isLoading ? 1 : 0,
                      duration: const Duration(milliseconds: 500),
                      child: const Icon(
                        Icons.refresh,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    onPressed: state.isLoading
                        ? null
                        : () {
                            context.read<BoardBloc>().add(
                              const BoardRefreshed(),
                            );
                          },
                  ),
                );
              },
            ),
          ],
        ),
        body: BlocConsumer<BoardBloc, BoardState>(
          listener: (context, state) {
            if (state.failure != null) {
              AppToast.error(
                context,
                message: state.failure!.message,
                duration: const Duration(seconds: 4),
              );
            }
            if (state.successMessage != null) {
              AppToast.success(context, message: state.successMessage!);
              context.read<BoardBloc>().add(const MessageCleared());
            }
          },
          builder: (context, state) {
            if (state.isLoading && !state.isInitialized) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Loading properties...',
                      style: TextStyle(
                        fontFamily: 'gilroy',
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (!state.hasProperties && state.isInitialized) {
              return Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 20,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.inbox_outlined,
                            size: 80,
                            color: Color(0xFF9CA3AF),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'No properties yet',
                          style: TextStyle(
                            fontFamily: 'gilroy',
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Add your first property to get started',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF6B7280),
                            fontFamily: 'gilroy',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: FloatingBottomBar(),
                  ),
                ],
              );
            }

            return Stack(
              children: [
                KanbanBoard(state: state),
                const Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: FloatingBottomBar(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
