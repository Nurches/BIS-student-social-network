import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../domain/admin_models.dart';
import 'admin_event_screen.dart';
import 'admin_providers.dart';
import 'admin_widgets.dart';
import 'event_form_screen.dart';

/// Every event of the caller's communities, newest first, with a filter by
/// state; "New event" for the owner of a confirmed community.
class AdminEventsTab extends ConsumerStatefulWidget {
  const AdminEventsTab({required this.me, super.key});

  final AdminMe me;

  @override
  ConsumerState<AdminEventsTab> createState() => _AdminEventsTabState();
}

enum _Filter { all, open, live, finished, cancelled }

class _AdminEventsTabState extends ConsumerState<AdminEventsTab> {
  _Filter _filter = _Filter.all;

  bool _matches(AdminEvent e) => switch (_filter) {
    _Filter.all => true,
    _Filter.open =>
      e.state == AdminEventState.open || e.state == AdminEventState.closed,
    _Filter.live => e.state == AdminEventState.live,
    _Filter.finished => e.state == AdminEventState.finished,
    _Filter.cancelled => e.state == AdminEventState.cancelled,
  };

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final events = ref.watch(adminEventsProvider);
    final publishable = widget.me.publishable;
    final labels = {
      _Filter.all: t.admFilterAll,
      _Filter.open: t.admFilterUpcoming,
      _Filter.live: t.admStateLive,
      _Filter.finished: t.admStateFinished,
      _Filter.cancelled: t.admStateCancelled,
    };

    return Scaffold(
      floatingActionButton: publishable.isEmpty
          ? null
          : FloatingActionButton.extended(
              key: const ValueKey('admin-new-event'),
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
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                for (final f in _Filter.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(labels[f]!),
                      selected: _filter == f,
                      onSelected: (_) => setState(() => _filter = f),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: AdminAsync(
              value: events,
              onRefresh: () async {
                refreshAdmin(ref);
                await ref.read(adminEventsProvider.future);
              },
              builder: (all) {
                final shown = all.where(_matches).toList();
                if (shown.isEmpty) {
                  return ListView(
                    children: [
                      EmptyState(
                        icon: Icons.event_note,
                        title: t.admNoEvents,
                        message: publishable.isEmpty
                            ? t.admNoEventsHint
                            : t.admNoEventsPublish,
                      ),
                    ],
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 96),
                  itemCount: shown.length,
                  itemBuilder: (context, i) => AdminEventCard(event: shown[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AdminEventCard extends StatelessWidget {
  const AdminEventCard({required this.event, super.key});

  final AdminEvent event;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => AdminEventScreen(eventId: event.id),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CommunityAvatar(
                    communityId: event.communityId,
                    name: event.communityName,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      event.communityName,
                      style: theme.textTheme.labelMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  EventStatePill(event.state),
                ],
              ),
              const SizedBox(height: 8),
              Text(event.title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(eventTimeRange(event), style: theme.textTheme.bodySmall),
              const SizedBox(height: 10),
              CapacityBar(
                freePlaces: event.participantLimit - event.confirmedCount,
                limit: event.participantLimit,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 14,
                runSpacing: 4,
                children: [
                  _Count(
                    Icons.how_to_reg,
                    '${event.confirmedCount}/${event.participantLimit}',
                    t.admConfirmed,
                  ),
                  if (event.waitingCount > 0)
                    _Count(
                      Icons.hourglass_top,
                      '${event.waitingCount}',
                      t.admWaiting,
                    ),
                  if (event.attendedCount > 0)
                    _Count(
                      Icons.qr_code_scanner,
                      '${event.attendedCount}',
                      t.admAttended,
                    ),
                  if (event.averageRating != null)
                    _Count(
                      Icons.star_outline,
                      ratingText(event.averageRating),
                      t.admRating,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Count extends StatelessWidget {
  const _Count(this.icon, this.value, this.label);

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '$label: $value',
    excludeSemantics: true,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16),
        const SizedBox(width: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    ),
  );
}
