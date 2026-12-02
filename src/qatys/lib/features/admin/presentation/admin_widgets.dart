import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/date_format.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../domain/admin_models.dart';
import 'admin_providers.dart';

/// A number with a label, for the dashboard and the event screen.
class AdminStatTile extends StatelessWidget {
  const AdminStatTile({
    required this.value,
    required this.label,
    this.icon,
    this.color,
    this.onTap,
    super.key,
  });

  final String value;
  final String label;
  final IconData? icon;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = color ?? theme.colorScheme.primary;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, color: accent, size: 22),
                const SizedBox(height: 8),
              ],
              Text(
                value,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: accent,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Two tiles per row on a phone, three on a wider screen.
class AdminStatGrid extends StatelessWidget {
  const AdminStatGrid({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth >= 560 ? 3 : 2;
      const gap = 10.0;
      final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final child in children) SizedBox(width: width, child: child),
        ],
      );
    },
  );
}

String adminStateLabel(AppLocalizations t, AdminEventState state) =>
    switch (state) {
      AdminEventState.open => t.admStateOpen,
      AdminEventState.closed => t.admStateClosed,
      AdminEventState.live => t.admStateLive,
      AdminEventState.finished => t.admStateFinished,
      AdminEventState.cancelled => t.admStateCancelled,
      AdminEventState.draft => t.admStateDraft,
    };

class EventStatePill extends StatelessWidget {
  const EventStatePill(this.state, {super.key});

  final AdminEventState state;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (background, foreground, icon) = switch (state) {
      AdminEventState.open => (
        const Color(0xFFE3F4E8),
        const Color(0xFF1B6B34),
        Icons.how_to_reg,
      ),
      AdminEventState.closed => (
        colors.surfaceContainerHighest,
        colors.onSurfaceVariant,
        Icons.lock_clock,
      ),
      AdminEventState.live => (
        const Color(0xFFFFF1D6),
        const Color(0xFF8A5300),
        Icons.sensors,
      ),
      AdminEventState.finished => (
        colors.secondaryContainer,
        colors.onSecondaryContainer,
        Icons.flag,
      ),
      AdminEventState.cancelled => (
        const Color(0xFFFDE3E3),
        AppTheme.urgent,
        Icons.block,
      ),
      AdminEventState.draft => (
        colors.surfaceContainerHighest,
        colors.onSurfaceVariant,
        Icons.edit_note,
      ),
    };
    return Pill(
      text: adminStateLabel(context.l10n, state),
      background: background,
      foreground: foreground,
      icon: icon,
    );
  }
}

/// Loading, a failure with Retry, or the data with pull-to-refresh.
class AdminAsync<T> extends StatelessWidget {
  const AdminAsync({
    required this.value,
    required this.onRefresh,
    required this.builder,
    super.key,
  });

  final AsyncValue<T> value;
  final Future<void> Function() onRefresh;
  final Widget Function(T data) builder;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncValue(:final T value, hasValue: true) => RefreshIndicator(
      onRefresh: onRefresh,
      child: builder(value),
    ),
    AsyncError(:final error) => LoadFailure(
      message: adminErrorText(context.l10n, error),
      onRetry: onRefresh,
    ),
    _ => const Center(child: CircularProgressIndicator()),
  };
}

/// Runs a change on the server; a refusal is shown as a snackbar.
/// Returns the result, or null when it failed.
Future<T?> runAdminAction<T>(
  BuildContext context,
  Future<T> Function() action, {
  String Function(T result)? success,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final t = context.l10n;
  try {
    final result = await action();
    if (success != null) {
      messenger.showSnackBar(SnackBar(content: Text(success(result))));
    }
    return result;
  } on Object catch (e) {
    messenger.showSnackBar(
      SnackBar(
        content: Text(adminErrorText(t, e)),
        backgroundColor: AppTheme.urgent,
      ),
    );
    return null;
  }
}

/// "Are you sure?" with a red button for what cannot be undone.
Future<bool> confirmAdmin(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
  bool destructive = false,
}) async {
  final t = context.l10n;
  final yes = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(t.admCancel),
        ),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(backgroundColor: AppTheme.urgent)
              : null,
          onPressed: () => Navigator.pop(context, true),
          child: Text(action),
        ),
      ],
    ),
  );
  return yes ?? false;
}

/// `4.5 ★` or a dash.
String ratingText(double? rating) =>
    rating == null ? '—' : '${rating.toStringAsFixed(1)} ★';

/// `12.5%` or a dash.
String percentText(double? value) =>
    value == null ? '—' : '${value.toStringAsFixed(value % 1 == 0 ? 0 : 1)}%';

/// `Tue 20 Nov, 10:00 – 12:00`.
String eventTimeRange(AdminEvent event) {
  final sameDay =
      event.startsAt.year == event.endsAt.year &&
      event.startsAt.month == event.endsAt.month &&
      event.startsAt.day == event.endsAt.day;
  return '${formatDateTime(event.startsAt)} – '
      '${sameDay ? formatTime(event.endsAt) : formatDateTime(event.endsAt)}';
}
