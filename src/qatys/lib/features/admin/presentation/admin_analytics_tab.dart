import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/date_format.dart';
import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../domain/admin_models.dart';
import 'admin_event_screen.dart';
import 'admin_providers.dart';
import 'admin_widgets.dart';

/// Registered vs attended, no-show and ratings: totals, per community, per
/// event. No-show counts only events that ended.
class AdminAnalyticsTab extends ConsumerWidget {
  const AdminAnalyticsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final analytics = ref.watch(adminAnalyticsProvider);
    return AdminAsync(
      value: analytics,
      onRefresh: () async {
        ref.invalidate(adminAnalyticsProvider);
        await ref.read(adminAnalyticsProvider.future);
      },
      builder: (a) {
        if (a.totals.events == 0) {
          return ListView(
            children: [
              EmptyState(
                icon: Icons.insights,
                title: t.admNoAnalytics,
                message: t.admNoAnalyticsHint,
              ),
            ],
          );
        }
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            _SummaryGrid(summary: a.totals),
            if (a.communities.length > 1) ...[
              SectionTitle(t.admByCommunity),
              for (final c in a.communities)
                Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    leading: CommunityAvatar(
                      communityId: c.communityId,
                      name: c.communityName,
                      size: 32,
                    ),
                    title: Text(c.communityName),
                    subtitle: Text(_summaryLine(t, c.summary)),
                  ),
                ),
            ],
            SectionTitle(t.admByEvent),
            for (final e in a.events) _EventRow(event: e),
          ],
        );
      },
    );
  }

  static String _summaryLine(AppLocalizations t, AnalyticsSummary s) =>
      '${t.admAttendedOf(s.attended, s.registered)} · '
      '${t.admNoShow}: ${percentText(s.noShowRate)} · '
      '${ratingText(s.averageRating)}';
}

class _SummaryGrid extends StatelessWidget {
  const _SummaryGrid({required this.summary});

  final AnalyticsSummary summary;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final s = summary;
    return AdminStatGrid(
      children: [
        AdminStatTile(
          value: '${s.events}',
          label: t.admEventsHeld(s.finishedEvents),
          icon: Icons.event_available,
        ),
        AdminStatTile(
          value: '${s.attended} / ${s.registered}',
          label: t.admAttended,
          icon: Icons.qr_code_scanner,
          color: const Color(0xFF1B8A3A),
        ),
        AdminStatTile(
          value: percentText(s.attendanceRate),
          label: t.admAttendance,
          icon: Icons.trending_up,
        ),
        AdminStatTile(
          value: percentText(s.noShowRate),
          label: t.admNoShow,
          icon: Icons.person_off_outlined,
          color: const Color(0xFFC62828),
        ),
        AdminStatTile(
          value: ratingText(s.averageRating),
          label: t.admRatingsCount(s.feedbackCount),
          icon: Icons.star_outline,
          color: const Color(0xFFB7791F),
        ),
      ],
    );
  }
}

class _EventRow extends StatelessWidget {
  const _EventRow({required this.event});

  final AnalyticsEvent event;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final e = event;
    final share = e.registered == 0 ? 0.0 : e.attended / e.registered;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => AdminEventScreen(eventId: e.eventId),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(e.title, style: theme.textTheme.titleSmall),
                  ),
                  if (!e.finished)
                    const EventStatePill(AdminEventState.live)
                  else
                    Text(ratingText(e.averageRating)),
                ],
              ),
              Text(
                '${e.communityName} · ${formatDateTime(e.startsAt)}',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: share.clamp(0.0, 1.0),
                  minHeight: 6,
                  color: const Color(0xFF1B8A3A),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                [
                  t.admAttendedOf(e.attended, e.registered),
                  if (e.noShow != null)
                    '${t.admNoShow}: ${e.noShow} (${percentText(e.noShowRate)})',
                  t.admRatingsCount(e.feedbackCount),
                ].join(' · '),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
