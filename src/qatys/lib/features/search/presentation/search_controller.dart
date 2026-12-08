import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/search_repository_provider.dart';
import '../domain/search_repository.dart';

/// The answer of `GET /search` for one normalised query (trimmed, single
/// spaces). A query shorter than [SearchRepository.minQueryLength] is not
/// sent: the server would refuse it.
final searchResultsProvider = FutureProvider.autoDispose
    .family<SearchResults, String>((ref, query) {
      if (query.length < SearchRepository.minQueryLength) {
        return SearchResults.empty;
      }
      return ref.read(searchRepositoryProvider).search(query);
    }, retry: (_, _) => null);

/// `"  career   day "` → `"career day"`, cut to what the server accepts.
String normaliseSearchQuery(String raw) {
  final text = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  return text.length > SearchRepository.maxQueryLength
      ? text.substring(0, SearchRepository.maxQueryLength).trimRight()
      : text;
}
