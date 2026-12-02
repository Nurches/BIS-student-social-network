import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/date_format.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../../community/domain/community.dart';
import '../domain/admin_models.dart';
import 'admin_providers.dart';
import 'admin_widgets.dart';

/// Requests waiting for the Student Union first (approve / reject), then
/// every community. A moderator creates and edits communities here.
class AdminCommunitiesTab extends ConsumerWidget {
  const AdminCommunitiesTab({required this.me, super.key});

  final AdminMe me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final communities = ref.watch(adminCommunitiesProvider);
    return Scaffold(
      floatingActionButton: me.isModerator
          ? FloatingActionButton.extended(
              key: const ValueKey('admin-new-community'),
              onPressed: () => showCommunityForm(context, ref),
              icon: const Icon(Icons.group_add),
              label: Text(t.admNewCommunity),
            )
          : null,
      body: AdminAsync(
        value: communities,
        onRefresh: () async {
          refreshAdmin(ref);
          await ref.read(adminCommunitiesProvider.future);
        },
        builder: (all) {
          final pending = [
            for (final c in all)
              if (c.status == CommunityStatus.pending) c,
          ];
          final others = [
            for (final c in all)
              if (c.status != CommunityStatus.pending) c,
          ];
          return ListView(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 96),
            children: [
              if (pending.isNotEmpty) ...[
                SectionTitle(t.admRequests),
                for (final c in pending)
                  _CommunityCard(community: c, me: me, isRequest: true),
              ],
              SectionTitle(t.admCommunities),
              if (others.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(t.admNoCommunities),
                ),
              for (final c in others) _CommunityCard(community: c, me: me),
            ],
          );
        },
      ),
    );
  }
}

class _CommunityCard extends ConsumerWidget {
  const _CommunityCard({
    required this.community,
    required this.me,
    this.isRequest = false,
  });

  final AdminCommunity community;
  final AdminMe me;
  final bool isRequest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final c = community;
    final repository = ref.read(adminRepositoryProvider);
    final canReview = me.isModerator && c.owner.id != me.studentId;

    final (pillText, pillBg, pillFg) = switch (c.status) {
      CommunityStatus.confirmed => (
        t.admConfirmedCommunity,
        const Color(0xFFE3F4E8),
        const Color(0xFF1B6B34),
      ),
      CommunityStatus.pending => (
        t.admPendingCommunity,
        const Color(0xFFFFF1D6),
        const Color(0xFF8A5300),
      ),
      CommunityStatus.rejected => (
        t.admRejectedCommunity,
        const Color(0xFFFDE3E3),
        AppTheme.urgent,
      ),
    };

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: me.isModerator
            ? () => showCommunityForm(context, ref, community: c)
            : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CommunityAvatar(communityId: c.id, name: c.name, size: 36),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(c.name, style: theme.textTheme.titleMedium),
                  ),
                  Pill(text: pillText, background: pillBg, foreground: pillFg),
                ],
              ),
              if (c.description case final d? when d.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(d),
              ],
              const SizedBox(height: 8),
              Text(
                t.admOwner(c.owner.fullName, c.owner.email),
                style: theme.textTheme.bodySmall,
              ),
              Text(
                isRequest
                    ? t.admRequestedAt(formatDateTime(c.createdAt))
                    : t.admCommunityCounts(
                        c.subscriberCount,
                        c.publishedEvents,
                        c.openEvents,
                      ),
                style: theme.textTheme.bodySmall,
              ),
              if (c.rejectReason case final reason?
                  when c.status == CommunityStatus.rejected)
                Text(
                  t.admRejectReason(reason),
                  style: theme.textTheme.bodySmall,
                ),
              if (isRequest && canReview) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        key: ValueKey('reject-${c.id}'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.urgent,
                        ),
                        onPressed: () async {
                          final reason = await _askReason(context);
                          if (reason == null || !context.mounted) return;
                          final ok = await runAdminAction(
                            context,
                            () => repository.rejectCommunity(
                              c.id,
                              reason: reason.isEmpty ? null : reason,
                            ),
                            success: (_) => t.admRejectedDone,
                          );
                          if (ok != null) refreshAdmin(ref);
                        },
                        child: Text(t.admReject),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        key: ValueKey('approve-${c.id}'),
                        onPressed: () async {
                          final ok = await runAdminAction(
                            context,
                            () => repository.approveCommunity(c.id),
                            success: (_) => t.admApprovedDone,
                          );
                          if (ok != null) refreshAdmin(ref);
                        },
                        child: Text(t.admApprove),
                      ),
                    ),
                  ],
                ),
              ],
              if (isRequest && me.isModerator && !canReview)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    t.admErrOwnRequest,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// The reason the student will see; empty = no reason, null = closed.
  Future<String?> _askReason(BuildContext context) => showDialog<String>(
    context: context,
    builder: (_) => const _ReasonDialog(),
  );
}

class _ReasonDialog extends StatefulWidget {
  const _ReasonDialog();

  @override
  State<_ReasonDialog> createState() => _ReasonDialogState();
}

class _ReasonDialogState extends State<_ReasonDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.admRejectTitle),
      content: TextField(
        key: const ValueKey('reject-reason'),
        controller: _reason,
        maxLength: 300,
        maxLines: 3,
        decoration: InputDecoration(hintText: t.admRejectHint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(t.admCancel),
        ),
        FilledButton(
          key: const ValueKey('reject-confirm'),
          style: FilledButton.styleFrom(backgroundColor: AppTheme.urgent),
          onPressed: () => Navigator.pop(context, _reason.text.trim()),
          child: Text(t.admReject),
        ),
      ],
    );
  }
}

/// Create a community (no [community]) or edit one: moderator only.
Future<void> showCommunityForm(
  BuildContext context,
  WidgetRef ref, {
  AdminCommunity? community,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _CommunityForm(community: community),
);

class _CommunityForm extends ConsumerStatefulWidget {
  const _CommunityForm({this.community});

  final AdminCommunity? community;

  @override
  ConsumerState<_CommunityForm> createState() => _CommunityFormState();
}

class _CommunityFormState extends ConsumerState<_CommunityForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.community?.name);
  late final _description = TextEditingController(
    text: widget.community?.description,
  );
  late final _owner = TextEditingController(
    text: widget.community?.owner.email,
  );
  late bool _confirmed = widget.community?.isConfirmed ?? true;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _owner.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final t = context.l10n;
    final repository = ref.read(adminRepositoryProvider);
    final original = widget.community;
    final name = _name.text.trim();
    final description = _description.text.trim();
    final owner = _owner.text.trim();
    setState(() => _saving = true);
    // Both calls start before any await, while the context is current.
    final request = original == null
        ? runAdminAction(
            context,
            () => repository.createCommunity(
              name: name,
              description: description.isEmpty ? null : description,
              ownerEmail: owner,
              isConfirmed: _confirmed,
            ),
            success: (_) => t.admCommunityCreated,
          )
        : runAdminAction(
            context,
            () => repository.updateCommunity(
              original.id,
              name: name == original.name ? null : name,
              description: description == (original.description ?? '')
                  ? null
                  : description,
              ownerEmail: owner == original.owner.email ? null : owner,
              isConfirmed: _confirmed == original.isConfirmed
                  ? null
                  : _confirmed,
            ),
            success: (_) => t.admSaved,
          );
    final saved = await request;
    if (!mounted) return;
    setState(() => _saving = false);
    if (saved != null) {
      refreshAdmin(ref);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final isEdit = widget.community != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isEdit ? t.admEditCommunity : t.admNewCommunity,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('community-name'),
                controller: _name,
                maxLength: 120,
                decoration: InputDecoration(labelText: t.admCommunityName),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? t.admFormRequired : null,
              ),
              TextFormField(
                controller: _description,
                maxLength: 2000,
                maxLines: 3,
                decoration: InputDecoration(labelText: t.admFormDescription),
              ),
              TextFormField(
                key: const ValueKey('community-owner'),
                controller: _owner,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                decoration: InputDecoration(
                  labelText: t.admOwnerEmail,
                  helperText: t.admOwnerEmailHint,
                ),
                validator: (v) =>
                    (v ?? '').contains('@') ? null : t.admFormRequired,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(t.admConfirmedSwitch),
                subtitle: Text(t.admConfirmedSwitchHint),
                value: _confirmed,
                onChanged: (v) => setState(() => _confirmed = v),
              ),
              const SizedBox(height: 8),
              FilledButton(
                key: const ValueKey('community-save'),
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(isEdit ? t.admSave : t.admCreate),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
