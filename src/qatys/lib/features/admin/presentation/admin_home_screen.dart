import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/date_format.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/l10n.dart';
import '../domain/admin_models.dart';
import 'admin_analytics_tab.dart';
import 'admin_communities_tab.dart';
import 'admin_events_tab.dart';
import 'admin_notifications_screen.dart';
import 'admin_providers.dart';
import 'admin_students_tab.dart';
import 'admin_widgets.dart';
import 'check_in_screen.dart';
import 'event_form_screen.dart';

/// The admin panel in the app (Profile → Admin panel): everything the /admin
/// web page does, so an organiser never needs the website. A moderator sees
/// every community and the Students tab; an owner sees their own communities.
class AdminHomeScreen extends ConsumerWidget {
  const AdminHomeScreen({required this.me, super.key});

  final AdminMe me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final tabs = [
      (Tab(text: t.admTabOverview), _OverviewTab(me: me)),
      (Tab(text: t.admTabEvents), AdminEventsTab(me: me)),
      (Tab(text: t.admTabCommunities), AdminCommunitiesTab(me: me)),
      if (me.isModerator)
        (Tab(text: t.admTabStudents), const AdminStudentsTab()),
      (Tab(text: t.admTabAnalytics), const AdminAnalyticsTab()),
    ];
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.adminPanel),
          actions: [
            IconButton(
              key: const ValueKey('admin-appbar-scan'),
              tooltip: t.admScanTickets,
              icon: const Icon(Icons.qr_code_scanner),
              onPressed: () => openCheckIn(context, ref),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [for (final (tab, _) in tabs) tab],
          ),
        ),
        body: TabBarView(children: [for (final (_, body) in tabs) body]),
      ),
    );
  }
}

/// The door: straight to the scanner when one event is open for check-in,
/// a choice when several are, a message when none is.
Future<void> openCheckIn(BuildContext context, WidgetRef ref) async {
  final t = context.l10n;
  final events = await runAdminAction(
    context,
    () => ref.read(adminRepositoryProvider).events(),
  );
  if (events == null || !context.mounted) return;
  final now = DateTime.now();
  final open = [
    for (final e in events)
      if (e.checkInOpenAt(now)) e,
  ]..sort((a, b) => a.startsAt.compareTo(b.startsAt));

  AdminEvent? chosen;
  if (open.isEmpty) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(t.admNoCheckInNow)));
    return;
  } else if (open.length == 1) {
    chosen = open.single;
  } else {
    chosen = await showModalBottomSheet<AdminEvent>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                t.admChooseEvent,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final e in open)
              ListTile(
                leading: const Icon(Icons.event),
                title: Text(e.title),
                subtitle: Text('${e.communityName} · ${eventTimeRange(e)}'),
                onTap: () => Navigator.pop(context, e),
              ),
          ],
        ),
      ),
    );
  }
  if (chosen == null || !context.mounted) return;
  await Navigator.push(
    context,
    MaterialPageRoute<void>(builder: (_) => CheckInScreen(event: chosen!)),
  );
}

class _OverviewTab extends ConsumerWidget {
  const _OverviewTab({required this.me});

  final AdminMe me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final overview = ref.watch(adminOverviewProvider);
    final publishable = me.publishable;

    return AdminAsync(
      value: overview,
      onRefresh: () async {
        refreshAdmin(ref);
        await ref.read(adminOverviewProvider.future);
      },
      builder: (o) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppTheme.brandGradient,
              borderRadius: BorderRadius.circular(AppTheme.radius),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.admin_panel_settings,
                  color: Colors.white,
                  size: 36,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        me.fullName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        me.isModerator ? t.admRoleModerator : t.admRoleOwner,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (me.isModerator && o.pendingRequests > 0) ...[
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFFFFF1D6),
              child: ListTile(
                key: const ValueKey('admin-pending-banner'),
                leading: const Icon(Icons.inbox, color: Color(0xFF8A5300)),
                title: Text(t.admPendingRequests(o.pendingRequests)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => DefaultTabController.of(context).animateTo(2),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  key: const ValueKey('admin-overview-scan'),
                  onPressed: () => openCheckIn(context, ref),
                  icon: const Icon(Icons.qr_code_scanner),
                  label: Text(t.admScanTickets),
                ),
              ),
              if (publishable.isNotEmpty) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute<bool>(
                        builder: (_) =>
                            EventFormScreen.create(communities: publishable),
                      ),
                    ),
                    icon: const Icon(Icons.add),
                    label: Text(t.admNewEvent),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          AdminStatGrid(
            children: [
              AdminStatTile(
                value: '${o.openEvents}',
                label: t.admOpenEvents,
                icon: Icons.event_available,
                onTap: () => DefaultTabController.of(context).animateTo(1),
              ),
              AdminStatTile(
                value: '${o.publishedEvents}',
                label: t.admPublishedEvents,
                icon: Icons.event_note,
              ),
              AdminStatTile(
                value: '${o.cancelledEvents}',
                label: t.admCancelledEvents,
                icon: Icons.event_busy,
                color: AppTheme.urgent,
              ),
              AdminStatTile(
                value: '${o.communities}',
                label: t.admCommunities,
                icon: Icons.groups,
                onTap: () => DefaultTabController.of(context).animateTo(2),
              ),
              AdminStatTile(
                value: '${o.subscribers}',
                label: t.admSubscribers,
                icon: Icons.favorite_outline,
              ),
              AdminStatTile(
                value: '${o.confirmedRegistrations}',
                label: t.admConfirmed,
                icon: Icons.how_to_reg,
              ),
              AdminStatTile(
                value: '${o.waitingRegistrations}',
                label: t.admWaiting,
                icon: Icons.hourglass_top,
              ),
              AdminStatTile(
                value: '${o.notificationsSent} / ${o.notifications}',
                label: t.admPushesSent,
                icon: Icons.notifications_outlined,
              ),
              if (o.students case final students?)
                AdminStatTile(
                  value: '$students',
                  label: t.admStudents,
                  icon: Icons.school_outlined,
                ),
              if (o.devices case final devices?)
                AdminStatTile(
                  value: '$devices',
                  label: t.admDevices,
                  icon: Icons.phone_iphone,
                ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.receipt_long),
                  title: Text(t.admPushLog),
                  subtitle: Text(t.admPushLogHint(o.notificationsUnsent)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const AdminNotificationsScreen(),
                    ),
                  ),
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.send_to_mobile),
                  title: Text(t.admPushTest),
                  subtitle: Text(t.admPushTestHint),
                  onTap: () => runAdminAction(
                    context,
                    () => ref.read(adminRepositoryProvider).pushTest(),
                    success: (r) => r.fcmConfigured
                        ? t.admPushTestResult(r.sent, r.devices)
                        : t.admPushTestOff,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            t.admUpdatedAt(formatTime(DateTime.now())),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
