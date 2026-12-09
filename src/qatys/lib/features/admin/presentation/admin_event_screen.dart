import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/format/date_format.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../../event/presentation/poster_image.dart';
import '../domain/admin_models.dart';
import 'admin_providers.dart';
import 'admin_widgets.dart';
import 'check_in_screen.dart';
import 'event_form_screen.dart';

/// A picture chosen for a poster: its bytes and type, or null if the
/// organiser closed the gallery. A provider, so tests need no gallery.
typedef PosterPicker = Future<({Uint8List bytes, String mime})?> Function();

final posterPickerProvider = Provider<PosterPicker>((ref) => _pickFromGallery);

Future<({Uint8List bytes, String mime})?> _pickFromGallery() async {
  // Scaled and re-compressed on the phone, so the upload stays under the
  // server's 2 MB; the server scales it to 1600 px and strips EXIF anyway.
  final file = await ImagePicker().pickImage(
    source: ImageSource.gallery,
    maxWidth: 1600,
    maxHeight: 1600,
    imageQuality: 85,
  );
  if (file == null) return null;
  final bytes = await file.readAsBytes();
  final mime = posterMime(bytes);
  if (mime == null) throw const AdminException('unsupported_poster_type');
  return (bytes: bytes, mime: mime);
}

/// The type of an image by its first bytes, as the server checks it.
String? posterMime(Uint8List b) {
  if (b.length > 3 && b[0] == 0xFF && b[1] == 0xD8 && b[2] == 0xFF) {
    return 'image/jpeg';
  }
  if (b.length > 8 && b[0] == 0x89 && b[1] == 0x50 && b[2] == 0x4E) {
    return 'image/png';
  }
  if (b.length > 12 &&
      String.fromCharCodes(b.sublist(0, 4)) == 'RIFF' &&
      String.fromCharCodes(b.sublist(8, 12)) == 'WEBP') {
    return 'image/webp';
  }
  return null;
}

/// One event in the panel: numbers, the door scanner, edit, poster,
/// pushes, "Finish now", cancel, the participants and the ratings.
class AdminEventScreen extends ConsumerWidget {
  const AdminEventScreen({required this.eventId, super.key});

  final int eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final registrations = ref.watch(adminRegistrationsProvider(eventId));
    final event = registrations.value?.event;
    final title = event?.title ?? t.admEvent;
    return Scaffold(
      appBar: AppBar(title: Text(title, overflow: TextOverflow.ellipsis)),
      // At the door the scanner is the one action that matters: always
      // under the thumb, whatever the screen size.
      floatingActionButton: event != null && event.checkInOpenAt(DateTime.now())
          ? FloatingActionButton.extended(
              key: const ValueKey('admin-scan'),
              onPressed: () => _openScanner(context, event),
              icon: const Icon(Icons.qr_code_scanner),
              label: Text(t.admScanTickets),
            )
          : null,
      body: AdminAsync(
        value: registrations,
        onRefresh: () async {
          refreshAdmin(ref, eventId: eventId);
          await ref.read(adminRegistrationsProvider(eventId).future);
        },
        builder: (data) => _Body(data: data),
      ),
    );
  }
}

Future<void> _openScanner(BuildContext context, AdminEvent event) =>
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => CheckInScreen(event: event)),
    );

class _Body extends ConsumerWidget {
  const _Body({required this.data});

  final AdminRegistrations data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final event = data.event;
    final now = DateTime.now();
    final confirmed = [
      for (final r in data.items)
        if (r.status == AdminRegistrationStatus.confirmed) r,
    ];
    final waiting = [
      for (final r in data.items)
        if (r.status == AdminRegistrationStatus.waitingList) r,
    ]..sort((a, b) => (a.position ?? 0).compareTo(b.position ?? 0));
    final cancelled = [
      for (final r in data.items)
        if (r.status == AdminRegistrationStatus.cancelled) r,
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        _Header(event: event),
        const SizedBox(height: 12),
        AdminStatGrid(
          children: [
            AdminStatTile(
              value: '${event.confirmedCount} / ${event.participantLimit}',
              label: t.admConfirmed,
              icon: Icons.how_to_reg,
            ),
            AdminStatTile(
              value: '${event.waitingCount}',
              label: t.admWaiting,
              icon: Icons.hourglass_top,
            ),
            AdminStatTile(
              value: '${event.attendedCount}',
              label: t.admAttended,
              icon: Icons.qr_code_scanner,
              color: const Color(0xFF1B8A3A),
            ),
            AdminStatTile(
              value: ratingText(event.averageRating),
              label: t.admRatingsCount(event.feedbackCount),
              icon: Icons.star_outline,
              color: const Color(0xFFB7791F),
            ),
            AdminStatTile(
              value: '${event.sentCount} / ${event.notifiedCount}',
              label: t.admPushesSent,
              icon: Icons.notifications_outlined,
            ),
          ],
        ),
        const SizedBox(height: 16),
        _Actions(event: event, now: now),
        SectionTitle(t.admParticipants),
        if (data.items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(t.admNoParticipants),
          ),
        for (final r in confirmed) _RegistrationTile(r),
        if (waiting.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
            child: Text(t.admWaitingList, style: theme.textTheme.titleSmall),
          ),
          for (final r in waiting) _RegistrationTile(r),
        ],
        if (cancelled.isNotEmpty)
          ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 4),
            title: Text(t.admCancelledRegistrations(cancelled.length)),
            children: [for (final r in cancelled) _RegistrationTile(r)],
          ),
        if (event.feedbackCount > 0) ...[
          SectionTitle(t.admFeedback),
          _FeedbackSection(eventId: event.id),
        ],
      ],
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.event});

  final AdminEvent event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (event.posterUrl != null)
            AspectRatio(
              aspectRatio: 2,
              child: PosterImage(
                path: event.posterUrl,
                fallback: ColoredBox(color: communityColor(event.communityId)),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CommunityAvatar(
                      communityId: event.communityId,
                      name: event.communityName,
                      size: 28,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        event.communityName,
                        style: theme.textTheme.labelLarge,
                      ),
                    ),
                    EventStatePill(event.state),
                  ],
                ),
                const SizedBox(height: 10),
                Text(event.title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                _line(Icons.event, eventTimeRange(event)),
                if (event.previousStartsAt case final before?)
                  _line(Icons.update, t.admMovedFrom(formatDateTime(before))),
                _line(
                  Icons.timer_outlined,
                  t.admDeadlineAt(formatDateTime(event.registrationDeadline)),
                ),
                if (event.location case final place?) _line(Icons.place, place),
                if (event.description case final d? when d.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(d),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _line(IconData icon, String text) => Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    ),
  );
}

class _Actions extends ConsumerWidget {
  const _Actions({required this.event, required this.now});

  final AdminEvent event;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final repository = ref.read(adminRepositoryProvider);
    final cancelled = event.isCancelled;
    final started = !now.isBefore(event.startsAt);
    final ended = !now.isBefore(event.endsAt);

    void refresh() => refreshAdmin(ref, eventId: event.id);

    Future<void> pickPoster() async {
      final picked = await runAdminAction(
        context,
        () => ref.read(posterPickerProvider)(),
      );
      if (picked == null || !context.mounted) return;
      final ok = await runAdminAction(context, () async {
        await repository.uploadPoster(
          event.id,
          picked.bytes,
          mime: picked.mime,
        );
        return true;
      }, success: (_) => t.admPosterSaved);
      if (ok != null) refresh();
    }

    final buttons = <Widget>[
      // While check-in is open the scanner is the floating button.
      if (!cancelled && !event.checkInOpenAt(now))
        OutlinedButton.icon(
          onPressed: () => _openScanner(context, event),
          icon: const Icon(Icons.qr_code_scanner),
          label: Text(t.admScanTickets),
        ),
      if (!cancelled)
        OutlinedButton.icon(
          key: const ValueKey('admin-edit'),
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute<bool>(
                builder: (_) => EventFormScreen.edit(original: event),
              ),
            );
          },
          icon: const Icon(Icons.edit),
          label: Text(t.admEdit),
        ),
      if (!cancelled)
        OutlinedButton.icon(
          onPressed: pickPoster,
          icon: const Icon(Icons.image_outlined),
          label: Text(
            event.posterUrl == null ? t.admPosterAdd : t.admPosterReplace,
          ),
        ),
      if (event.posterUrl != null)
        OutlinedButton.icon(
          onPressed: () async {
            final ok = await runAdminAction(context, () async {
              await repository.deletePoster(event.id);
              return true;
            }, success: (_) => t.admPosterRemoved);
            if (ok != null) refresh();
          },
          icon: const Icon(Icons.hide_image_outlined),
          label: Text(t.admPosterRemove),
        ),
      if (!cancelled && !ended)
        OutlinedButton.icon(
          onPressed: () async {
            final ok = await runAdminAction(
              context,
              () => repository.notifyAgain(event.id),
              success: (r) => t.admNotifyResult(r.newRecipients, r.queued),
            );
            if (ok != null) refresh();
          },
          icon: const Icon(Icons.campaign_outlined),
          label: Text(t.admNotifyAgain),
        ),
      if (!cancelled && started && !ended)
        OutlinedButton.icon(
          key: const ValueKey('admin-finish'),
          onPressed: () async {
            final yes = await confirmAdmin(
              context,
              title: t.admFinishTitle,
              message: t.admFinishMessage,
              action: t.admFinishNow,
            );
            if (!yes || !context.mounted) return;
            final ok = await runAdminAction(
              context,
              () => repository.finishEvent(event.id),
              success: (_) => t.admFinished,
            );
            if (ok != null) refresh();
          },
          icon: const Icon(Icons.flag),
          label: Text(t.admFinishNow),
        ),
      if (!cancelled && !started)
        OutlinedButton.icon(
          key: const ValueKey('admin-cancel-event'),
          style: OutlinedButton.styleFrom(foregroundColor: AppTheme.urgent),
          onPressed: () async {
            final yes = await confirmAdmin(
              context,
              title: t.admCancelEventTitle,
              message: t.admCancelEventMessage(
                event.confirmedCount + event.waitingCount,
              ),
              action: t.admCancelEvent,
              destructive: true,
            );
            if (!yes || !context.mounted) return;
            final ok = await runAdminAction(
              context,
              () => repository.cancelEvent(event.id),
              success: (r) => t.admCancelledNotified(r.notified),
            );
            if (ok != null) refresh();
          },
          icon: const Icon(Icons.block),
          label: Text(t.admCancelEvent),
        ),
      // Final defence: the "D" of CRUD. Only an event nobody registered
      // for; otherwise the server says to cancel it instead.
      OutlinedButton.icon(
        key: const ValueKey('admin-delete-event'),
        style: OutlinedButton.styleFrom(foregroundColor: AppTheme.urgent),
        onPressed: () async {
          final yes = await confirmAdmin(
            context,
            title: t.admDeleteEventTitle,
            message: t.admDeleteEventMessage,
            action: t.admDeleteEvent,
            destructive: true,
          );
          if (!yes || !context.mounted) return;
          final container = ProviderScope.containerOf(context);
          final navigator = Navigator.of(context);
          final ok = await runAdminAction(context, () async {
            await repository.deleteEvent(event.id);
            return true;
          }, success: (_) => t.admEventDeleted);
          if (ok == null) return;
          // The screen of a deleted event has nothing to show: go back to
          // the list, then fetch the lists and counts again.
          navigator.pop();
          container
            ..invalidate(adminOverviewProvider)
            ..invalidate(adminEventsProvider)
            ..invalidate(adminAnalyticsProvider)
            ..invalidate(adminMeProvider);
        },
        icon: const Icon(Icons.delete_forever_outlined),
        label: Text(t.admDeleteEvent),
      ),
    ];
    return Wrap(spacing: 8, runSpacing: 8, children: buttons);
  }
}

class _RegistrationTile extends StatelessWidget {
  const _RegistrationTile(this.registration);

  final AdminRegistration registration;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final r = registration;
    final checked = r.checkedInAt;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 3),
      child: ListTile(
        leading: CircleAvatar(child: Text(initials(r.student.fullName))),
        title: Text(r.student.fullName),
        subtitle: Text(r.student.email),
        trailing: switch (r.status) {
          AdminRegistrationStatus.confirmed when checked != null => Pill(
            text: t.admCheckedInAt(formatTime(checked)),
            background: const Color(0xFFE3F4E8),
            foreground: const Color(0xFF1B6B34),
            icon: Icons.check,
          ),
          AdminRegistrationStatus.confirmed => null,
          AdminRegistrationStatus.waitingList => Text('#${r.position ?? '—'}'),
          AdminRegistrationStatus.cancelled => const Icon(Icons.close),
        },
      ),
    );
  }
}

class _FeedbackSection extends ConsumerWidget {
  const _FeedbackSection({required this.eventId});

  final int eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final feedback = ref.watch(adminFeedbackProvider(eventId));
    return switch (feedback) {
      AsyncData(:final value) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${ratingText(value.averageRating)} · '
                '${t.admRatingsCount(value.count)}',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (var stars = 5; stars >= 1; stars--)
                _DistributionRow(
                  stars: stars,
                  count: value.distribution[stars - 1],
                  total: value.count,
                ),
              if (value.items.any((f) => f.comment != null)) ...[
                const Divider(height: 24),
                Text(t.admComments, style: theme.textTheme.titleSmall),
                for (final f in value.items)
                  if (f.comment case final comment?)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text('${'★' * f.rating}  $comment'),
                    ),
              ],
            ],
          ),
        ),
      ),
      AsyncError(:final error) => Text(adminErrorText(t, error)),
      _ => const LinearProgressIndicator(),
    };
  }
}

class _DistributionRow extends StatelessWidget {
  const _DistributionRow({
    required this.stars,
    required this.count,
    required this.total,
  });

  final int stars;
  final int count;
  final int total;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        SizedBox(width: 28, child: Text('$stars★')),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: total == 0 ? 0 : count / total,
              minHeight: 8,
              color: const Color(0xFFE0A100),
            ),
          ),
        ),
        SizedBox(width: 32, child: Text('$count', textAlign: TextAlign.end)),
      ],
    ),
  );
}
