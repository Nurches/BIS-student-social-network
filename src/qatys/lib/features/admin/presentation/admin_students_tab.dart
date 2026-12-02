import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../domain/admin_models.dart';
import 'admin_providers.dart';
import 'admin_widgets.dart';

/// Moderator only: find a student, grant or remove the moderator role,
/// lift the lockout after 5 wrong passwords (NFR-02).
class AdminStudentsTab extends ConsumerStatefulWidget {
  const AdminStudentsTab({super.key});

  @override
  ConsumerState<AdminStudentsTab> createState() => _AdminStudentsTabState();
}

class _AdminStudentsTabState extends ConsumerState<AdminStudentsTab> {
  final _search = TextEditingController();
  Timer? _debounce;
  String _query = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (mounted) setState(() => _query = value.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final students = ref.watch(adminStudentsProvider(_query));
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: TextField(
            key: const ValueKey('student-search'),
            controller: _search,
            onChanged: _onChanged,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: t.admSearchStudents,
            ),
          ),
        ),
        Expanded(
          child: AdminAsync(
            value: students,
            onRefresh: () async {
              ref.invalidate(adminStudentsProvider(_query));
              await ref.read(adminStudentsProvider(_query).future);
            },
            builder: (list) => list.isEmpty
                ? ListView(
                    children: [
                      EmptyState(
                        icon: Icons.person_search,
                        title: t.admNoStudents,
                        message: t.admNoStudentsHint,
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 32),
                    itemCount: list.length,
                    itemBuilder: (context, i) => _StudentCard(
                      student: list[i],
                      onChanged: () =>
                          ref.invalidate(adminStudentsProvider(_query)),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class _StudentCard extends ConsumerWidget {
  const _StudentCard({required this.student, required this.onChanged});

  final AdminStudent student;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final s = student;
    final repository = ref.read(adminRepositoryProvider);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(child: Text(initials(s.fullName))),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.fullName, style: theme.textTheme.titleSmall),
                      Text(s.email, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
                if (s.isLocked)
                  const Pill(
                    text: '🔒',
                    background: Color(0xFFFDE3E3),
                    foreground: AppTheme.urgent,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              t.admStudentCounts(
                s.subscriptions,
                s.activeRegistrations,
                s.devices,
                s.ownedCommunities,
              ),
              style: theme.textTheme.bodySmall,
            ),
            SwitchListTile(
              key: ValueKey('moderator-${s.id}'),
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(t.admModeratorRole),
              value: s.isModerator,
              onChanged: (value) async {
                final ok = await runAdminAction(
                  context,
                  () async {
                    await repository.setModerator(s.id, isModerator: value);
                    return true;
                  },
                  success: (_) => value ? t.admRoleGranted : t.admRoleRemoved,
                );
                if (ok != null) onChanged();
              },
            ),
            if (s.isLocked)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  key: ValueKey('unlock-${s.id}'),
                  onPressed: () async {
                    final ok = await runAdminAction(context, () async {
                      await repository.unlockStudent(s.id);
                      return true;
                    }, success: (_) => t.admUnlocked);
                    if (ok != null) onChanged();
                  },
                  icon: const Icon(Icons.lock_open),
                  label: Text(t.admUnlock),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
