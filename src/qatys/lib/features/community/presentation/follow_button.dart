import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../l10n/l10n.dart';
import '../domain/community.dart';
import 'communities_controller.dart';

/// "Follow" / "Following ✓". The change shows at once and goes back with a
/// message when the server cannot be reached.
class FollowButton extends ConsumerWidget {
  const FollowButton({
    required this.community,
    this.expanded = false,
    super.key,
  });

  final Community community;

  /// Full width on the community screen, compact in the list.
  final bool expanded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final following = community.isSubscribed;
    final size = expanded ? const Size.fromHeight(52) : const Size(112, 48);
    final t = context.l10n;

    // Week 12: the student's own request cannot be followed until approved.
    if (community.isPending) {
      return OutlinedButton.icon(
        style: OutlinedButton.styleFrom(minimumSize: size),
        onPressed: null,
        icon: const Icon(Icons.hourglass_top, size: 18),
        label: Text(t.inReview),
      );
    }

    Future<void> toggle() async {
      final messenger = ScaffoldMessenger.of(context);
      try {
        await ref
            .read(communitiesProvider.notifier)
            .setSubscribed(community.id, subscribed: !following);
      } on ApiException catch (e) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              e is NetworkException ? t.followNoConnection : t.followFailed,
            ),
          ),
        );
      }
    }

    return following
        ? OutlinedButton.icon(
            style: OutlinedButton.styleFrom(minimumSize: size),
            onPressed: toggle,
            icon: const Icon(Icons.check, size: 18),
            label: Text(t.followingButton),
          )
        : FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: size),
            onPressed: toggle,
            icon: const Icon(Icons.add, size: 18),
            label: Text(t.follow),
          );
  }
}
