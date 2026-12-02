import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/date_format.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../domain/admin_models.dart';
import 'admin_providers.dart';
import 'admin_widgets.dart';

/// The push delivery log of the caller's communities, newest first: who got
/// what and whether FCM accepted it.
class AdminNotificationsScreen extends ConsumerWidget {
  const AdminNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final log = ref.watch(adminNotificationsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(t.admPushLog)),
      body: AdminAsync(
        value: log,
        onRefresh: () async {
          ref.invalidate(adminNotificationsProvider);
          await ref.read(adminNotificationsProvider.future);
        },
        builder: (items) => items.isEmpty
            ? ListView(
                children: [
                  EmptyState(
                    icon: Icons.notifications_none,
                    title: t.admNoPushes,
                    message: t.admNoPushesHint,
                  ),
                ],
              )
            : ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: items.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, i) => _Row(items[i]),
              ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.n);

  final AdminNotification n;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final kind = switch (n.kind) {
      'event_published' => t.admKindPublished,
      'waiting_list_promoted' => t.admKindPromoted,
      'event_cancelled' => t.admKindCancelled,
      'event_rescheduled' => t.admKindRescheduled,
      'community_approved' => t.admKindApproved,
      final other => other,
    };
    final sent = n.sentAt;
    return ListTile(
      leading: Icon(
        sent == null ? Icons.schedule_send : Icons.mark_email_read_outlined,
        color: sent == null ? AppTheme.urgent : const Color(0xFF1B8A3A),
      ),
      title: Text('$kind · ${n.eventTitle ?? n.communityName}'),
      subtitle: Text(
        '${n.studentName} (${n.studentEmail})\n'
        '${sent == null ? t.admNotSent(n.devices) : t.admSentAt(formatDateTime(sent))}',
      ),
      isThreeLine: true,
      trailing: Text(
        formatTime(n.createdAt),
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
