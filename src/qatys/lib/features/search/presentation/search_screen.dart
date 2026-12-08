import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/widgets/ui.dart';
import '../../../l10n/l10n.dart';
import '../../community/domain/community.dart';
import '../../community/presentation/communities_controller.dart';
import '../../community/presentation/explore_screen.dart';
import '../../event/presentation/event_card.dart';
import '../../feed/presentation/feed_controller.dart';
import '../domain/search_repository.dart';
import 'search_controller.dart';

/// Which kind of result the chips show.
enum SearchFilter { all, communities, events }

/// One search over two kinds of data, communities and events
/// (docs/api.md, GET /search). Opened from the feed and Explore.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  /// Time without typing before the query goes to the server.
  static const debounce = Duration(milliseconds: 300);

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _field = TextEditingController();
  Timer? _timer;
  String _query = '';
  SearchFilter _filter = SearchFilter.all;

  /// The last answer, kept on screen while the next one loads, so the list
  /// does not blink on every letter.
  SearchResults? _shown;

  @override
  void dispose() {
    _timer?.cancel();
    _field.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    _timer?.cancel();
    _timer = Timer(SearchScreen.debounce, () => _submit(text));
    setState(() {}); // the clear button follows the text at once
  }

  void _submit(String text) {
    _timer?.cancel();
    final query = normaliseSearchQuery(text);
    if (query != _query && mounted) setState(() => _query = query);
  }

  void _clear() {
    _field.clear();
    _timer?.cancel();
    setState(() {
      _query = '';
      _shown = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final tooShort = _query.length < SearchRepository.minQueryLength;
    final answer = tooShort ? null : ref.watch(searchResultsProvider(_query));
    if (answer case AsyncData(:final value)) _shown = value;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          key: const ValueKey('global-search-field'),
          controller: _field,
          autofocus: true,
          maxLength: SearchRepository.maxQueryLength,
          textInputAction: TextInputAction.search,
          onChanged: _onChanged,
          onSubmitted: _submit,
          decoration: InputDecoration(
            hintText: t.searchEverythingHint,
            counterText: '',
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            filled: false,
            prefixIcon: const Icon(Icons.search),
          ),
        ),
        actions: [
          if (_field.text.isNotEmpty)
            IconButton(
              tooltip: t.searchClear,
              icon: const Icon(Icons.close),
              onPressed: _clear,
            ),
        ],
        bottom: answer != null && answer.isLoading
            ? const PreferredSize(
                preferredSize: Size.fromHeight(2),
                child: LinearProgressIndicator(minHeight: 2),
              )
            : null,
      ),
      body: switch (answer) {
        null => EmptyState(
          icon: Icons.manage_search,
          title: t.searchPromptTitle,
          message: t.searchPromptHint,
        ),
        AsyncError(:final error) when _shown == null => LoadFailure(
          message: error is NetworkException ? t.errNoConnection : t.errServer,
          onRetry: () => ref.invalidate(searchResultsProvider(_query)),
        ),
        _ when _shown == null => const Center(
          child: CircularProgressIndicator(),
        ),
        _ => _Results(
          results: _shown!,
          filter: _filter,
          onFilter: (f) => setState(() => _filter = f),
          onReturn: () => ref.invalidate(searchResultsProvider(_query)),
        ),
      },
    );
  }
}

class _Results extends ConsumerWidget {
  const _Results({
    required this.results,
    required this.filter,
    required this.onFilter,
    required this.onReturn,
  });

  final SearchResults results;
  final SearchFilter filter;
  final ValueChanged<SearchFilter> onFilter;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final now = ref.watch(clockProvider)();

    if (results.isEmpty) {
      return EmptyState(
        icon: Icons.search_off,
        title: t.nothingFound,
        message: t.searchNothingHint,
      );
    }

    // Follow taps change Explore's list; show the same state here.
    final live = {
      for (final c
          in ref.watch(communitiesProvider).value ?? const <Community>[])
        c.id: c,
    };
    final communities = [for (final c in results.communities) live[c.id] ?? c];
    final showCommunities =
        filter != SearchFilter.events && communities.isNotEmpty;
    final showEvents =
        filter != SearchFilter.communities && results.events.isNotEmpty;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        // A Wrap, not a horizontal scroll: every chip stays visible, also
        // on a 320 dp phone in Kazakh.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (f, label, count) in [
                (
                  SearchFilter.all,
                  t.searchAll,
                  communities.length + results.events.length,
                ),
                (
                  SearchFilter.communities,
                  t.searchCommunities,
                  communities.length,
                ),
                (SearchFilter.events, t.searchEvents, results.events.length),
              ])
                ChoiceChip(
                  key: ValueKey('search-filter-${f.name}'),
                  label: Text('$label ($count)'),
                  selected: filter == f,
                  onSelected: (_) => onFilter(f),
                ),
            ],
          ),
        ),
        if (!showCommunities && !showEvents)
          EmptyState(
            icon: Icons.search_off,
            title: t.nothingFound,
            message: t.searchNothingHint,
          ),
        if (showCommunities) ...[
          SectionTitle('${t.searchCommunities} (${communities.length})'),
          for (final c in communities) CommunityTile(community: c),
        ],
        if (showEvents) ...[
          SectionTitle('${t.searchEvents} (${results.events.length})'),
          for (final e in results.events)
            EventCard(event: e, now: now, onReturn: onReturn),
        ],
      ],
    );
  }
}
