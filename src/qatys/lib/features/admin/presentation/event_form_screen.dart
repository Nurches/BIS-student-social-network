import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/date_format.dart';
import '../../../l10n/l10n.dart';
import '../domain/admin_models.dart';
import 'admin_providers.dart';
import 'admin_widgets.dart';

/// Publish a new event (the owner of a confirmed community), or edit one.
/// An edit sends only what changed: a new start pushes `event_rescheduled`
/// to everyone registered, a larger limit moves the waiting list up.
class EventFormScreen extends ConsumerStatefulWidget {
  const EventFormScreen.create({required this.communities, super.key})
    : original = null;

  const EventFormScreen.edit({required AdminEvent this.original, super.key})
    : communities = const [];

  final AdminEvent? original;

  /// Where a new event may be published.
  final List<AdminCommunityRef> communities;

  @override
  ConsumerState<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends ConsumerState<EventFormScreen> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.original?.title);
  late final _description = TextEditingController(
    text: widget.original?.description,
  );
  late final _location = TextEditingController(text: widget.original?.location);
  late final _limit = TextEditingController(
    text: widget.original?.participantLimit.toString(),
  );
  late int? _communityId = widget.communities.length == 1
      ? widget.communities.single.id
      : null;
  late DateTime? _startsAt = widget.original?.startsAt;
  late DateTime? _deadline = widget.original?.registrationDeadline;
  late DateTime? _endsAt = widget.original?.endsAt;
  bool _saving = false;
  String? _timeError;

  bool get _isEdit => widget.original != null;

  /// The times of a live or ended event cannot move any more.
  bool get _timesLocked =>
      widget.original != null &&
      !widget.original!.endsAt.isAfter(DateTime.now());

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _location.dispose();
    _limit.dispose();
    super.dispose();
  }

  Future<DateTime?> _pick(DateTime? current, DateTime fallback) async {
    final now = DateTime.now();
    final initial = current ?? fallback;
    final date = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(now) ? now : initial,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 730)),
    );
    if (date == null || !mounted) return null;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (time == null) return null;
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  String? _checkTimes(AppLocalizations t) {
    final starts = _startsAt;
    final deadline = _deadline;
    if (starts == null || deadline == null) return t.admFormTimesRequired;
    if (deadline.isAfter(starts)) return t.admErrDeadlineAfterStart;
    final end = _endsAt;
    if (end != null && !end.isAfter(starts)) return t.admErrEndBeforeStart;
    return null;
  }

  Future<void> _save() async {
    final t = context.l10n;
    final timeError = _checkTimes(t);
    setState(() => _timeError = timeError);
    if (!_form.currentState!.validate() || timeError != null) return;

    String? clean(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    final draft = EventDraft(
      title: _title.text.trim(),
      description: clean(_description),
      location: clean(_location),
      startsAt: _startsAt!,
      registrationDeadline: _deadline!,
      endsAt: _endsAt,
      participantLimit: int.parse(_limit.text.trim()),
    );
    final repository = ref.read(adminRepositoryProvider);
    setState(() => _saving = true);
    final original = widget.original;
    // Both calls start before any await, while the context is current.
    final request = original == null
        ? runAdminAction(
            context,
            () => repository.publishEvent(_communityId!, draft),
            success: (_) => t.admPublished,
          )
        : runAdminAction(
            context,
            () => repository.updateEvent(original, draft),
            success: (u) => [
              t.admSaved,
              if (u.promoted > 0) t.admPromoted(u.promoted),
              if (u.rescheduledNotified > 0)
                t.admRescheduledNotified(u.rescheduledNotified),
            ].join(' '),
          );
    final saved = await request;
    if (!mounted) return;
    setState(() => _saving = false);
    if (saved != null) {
      refreshAdmin(ref, eventId: original?.id);
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final now = DateTime.now();
    final defaultStart = DateTime(now.year, now.month, now.day + 7, 18);

    Widget timeTile({
      required Key key,
      required String label,
      required DateTime? value,
      required IconData icon,
      required ValueChanged<DateTime> onPicked,
      String? empty,
      DateTime? fallback,
    }) => ListTile(
      key: key,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label),
      subtitle: Text(
        value == null ? (empty ?? t.admFormPick) : formatDateTime(value),
      ),
      trailing: const Icon(Icons.edit_calendar),
      enabled: !_timesLocked,
      onTap: () async {
        final picked = await _pick(value, fallback ?? defaultStart);
        if (picked != null) setState(() => onPicked(picked));
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? t.admEditEvent : t.admNewEvent),
        actions: [
          TextButton(
            key: const ValueKey('event-form-save'),
            onPressed: _saving ? null : _save,
            child: Text(_isEdit ? t.admSave : t.admPublish),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            if (_saving) const LinearProgressIndicator(),
            if (!_isEdit) ...[
              DropdownButtonFormField<int>(
                key: const ValueKey('event-form-community'),
                initialValue: _communityId,
                decoration: InputDecoration(labelText: t.admCommunity),
                items: [
                  for (final c in widget.communities)
                    DropdownMenuItem(value: c.id, child: Text(c.name)),
                ],
                validator: (v) => v == null ? t.admFormRequired : null,
                onChanged: (v) => setState(() => _communityId = v),
              ),
              const SizedBox(height: 12),
            ],
            TextFormField(
              key: const ValueKey('event-form-title'),
              controller: _title,
              maxLength: 160,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: t.admFormTitle),
              validator: (v) =>
                  (v ?? '').trim().isEmpty ? t.admFormRequired : null,
            ),
            TextFormField(
              controller: _description,
              maxLength: 5000,
              minLines: 3,
              maxLines: 8,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: t.admFormDescription),
            ),
            TextFormField(
              controller: _location,
              maxLength: 160,
              decoration: InputDecoration(
                labelText: t.admFormLocation,
                prefixIcon: const Icon(Icons.place_outlined),
              ),
            ),
            TextFormField(
              key: const ValueKey('event-form-limit'),
              controller: _limit,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: t.admFormLimit,
                prefixIcon: const Icon(Icons.people_outline),
                helperText: _isEdit ? t.admFormLimitHint : null,
              ),
              validator: (v) {
                final n = int.tryParse((v ?? '').trim());
                return n == null || n < 1 || n > 10000
                    ? t.admFormLimitInvalid
                    : null;
              },
            ),
            const SizedBox(height: 8),
            if (_timesLocked)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(t.admFormTimesLocked),
              ),
            timeTile(
              key: const ValueKey('event-form-starts'),
              label: t.admFormStarts,
              value: _startsAt,
              icon: Icons.event,
              onPicked: (v) {
                // A moved event keeps its length unless the end was changed
                // by hand, as the server does.
                if (widget.original case final o? when _endsAt == o.endsAt) {
                  _endsAt = v.add(o.endsAt.difference(o.startsAt));
                }
                _startsAt = v;
              },
            ),
            timeTile(
              key: const ValueKey('event-form-deadline'),
              label: t.admFormDeadline,
              value: _deadline,
              icon: Icons.timer_outlined,
              fallback: _startsAt?.subtract(const Duration(days: 1)),
              onPicked: (v) => _deadline = v,
            ),
            timeTile(
              key: const ValueKey('event-form-ends'),
              label: t.admFormEnds,
              value: _endsAt,
              icon: Icons.flag_outlined,
              empty: t.admFormEndsDefault,
              fallback: _startsAt?.add(const Duration(hours: 2)),
              onPicked: (v) => _endsAt = v,
            ),
            if (_timeError case final error?)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  error,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            if (_isEdit && widget.original!.confirmedCount > 0) ...[
              const SizedBox(height: 12),
              Text(
                t.admFormRescheduleNote,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
