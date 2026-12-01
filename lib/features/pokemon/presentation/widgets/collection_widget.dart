import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/collection_bloc.dart';
import 'collection_pokemon_tile.dart';
import 'collection_stats_sheet.dart';

class CollectionWidget extends StatefulWidget {
  const CollectionWidget({super.key});

  @override
  State<CollectionWidget> createState() => _CollectionWidgetState();
}

class _CollectionWidgetState extends State<CollectionWidget> {
  Timer? _messageTimer;
  String? _lastMessage;

  @override
  void dispose() {
    _messageTimer?.cancel();
    super.dispose();
  }

  void _scheduleMessageClear(String message) {
    if (_lastMessage == message) return;
    _lastMessage = message;
    _messageTimer?.cancel();
    _messageTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      context.read<CollectionBloc>().add(const CollectionMessageCleared());
    });
  }

  void _clearMessageTimer() {
    _messageTimer?.cancel();
    _messageTimer = null;
    _lastMessage = null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Collection',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            IconButton.filledTonal(
              tooltip: 'Reload collection',
              icon: const Icon(Icons.refresh),
              onPressed: () =>
                  context.read<CollectionBloc>().add(const CollectionStarted()),
            ),
          ],
        ),
        const SizedBox(height: 16),
        BlocConsumer<CollectionBloc, CollectionState>(
          listener: (context, state) {
            final message = state.message;
            if (message == null) {
              _clearMessageTimer();
            } else {
              _scheduleMessageClear(message);
            }
          },
          builder: (context, state) {
            if (state.isLoading) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (state.isSaving) ...[
                  const LinearProgressIndicator(),
                  const SizedBox(height: 12),
                ],
                if (state.needsReload)
                  _StatusBanner(
                    icon: Icons.sync_problem,
                    message: 'Reload your collection before editing stats.',
                    color: theme.colorScheme.tertiaryContainer,
                    foreground: theme.colorScheme.onTertiaryContainer,
                    actionLabel: 'Reload',
                    onAction: () => context
                        .read<CollectionBloc>()
                        .add(const CollectionStarted()),
                  ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SizeTransition(
                      sizeFactor: animation,
                      axisAlignment: -1,
                      child: child,
                    ),
                  ),
                  child: state.message == null
                      ? const SizedBox.shrink()
                      : _StatusBanner(
                          key: ValueKey(state.message),
                          icon: Icons.info_outline,
                          message: state.message!,
                          color: theme.colorScheme.surfaceContainerHighest,
                          foreground: theme.colorScheme.onSurfaceVariant,
                        ),
                ),
                if (state.pokemon.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 32,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.catching_pokemon,
                          size: 40,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No collected Pokémon yet. Search and collect one!',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.95,
                    ),
                    itemCount: state.pokemon.length,
                    itemBuilder: (context, index) {
                      final pokemon = state.pokemon[index];
                      return CollectionPokemonTile(
                        pokemon: pokemon,
                        onTap: state.isSaving
                            ? null
                            : () {
                                final bloc = context.read<CollectionBloc>();
                                showModalBottomSheet<void>(
                                  context: context,
                                  isScrollControlled: true,
                                  useSafeArea: true,
                                  builder: (_) => BlocProvider.value(
                                    value: bloc,
                                    child: CollectionStatsSheet(pokemon: pokemon),
                                  ),
                                );
                              },
                      );
                    },
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    super.key,
    required this.icon,
    required this.message,
    required this.color,
    required this.foreground,
    this.actionLabel,
    this.onAction,
    this.onDismiss,
  });

  final IconData icon;
  final String message;
  final Color color;
  final Color foreground;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: foreground, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: foreground),
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(width: 8),
            TextButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
          if (onDismiss != null)
            IconButton(
              tooltip: 'Dismiss message',
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 32, height: 32),
              onPressed: onDismiss,
              icon: Icon(Icons.close, color: foreground, size: 18),
            ),
        ],
      ),
    );
  }
}
