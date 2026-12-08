import '../../community/domain/community.dart';
import '../../event/domain/event.dart';

/// One answer of `GET /search`: two kinds of data for one query.
class SearchResults {
  const SearchResults({required this.communities, required this.events});

  static const empty = SearchResults(communities: [], events: []);

  /// Confirmed communities whose name or description has every word.
  final List<Community> communities;

  /// Published events not ended yet whose title, description, location or
  /// community name has every word; open for registration first.
  final List<Event> events;

  bool get isEmpty => communities.isEmpty && events.isEmpty;
}

/// Implementations: `HttpSearchRepository` (real server) and
/// `MockEventRepository` (the in-memory server of mock mode).
/// Transport failures are thrown as `ApiException`.
abstract interface class SearchRepository {
  /// The server needs at least [minQueryLength] characters.
  static const minQueryLength = 2;

  /// The server refuses longer queries.
  static const maxQueryLength = 80;

  Future<SearchResults> search(String query);
}
