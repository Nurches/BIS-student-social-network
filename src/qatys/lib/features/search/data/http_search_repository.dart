import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/json_fields.dart';
import '../../community/data/community_json.dart';
import '../../event/data/event_json.dart';
import '../domain/search_repository.dart';

/// [SearchRepository] backed by the FastAPI server (docs/api.md, GET /search).
class HttpSearchRepository implements SearchRepository {
  HttpSearchRepository(this._api);

  final ApiClient _api;

  @override
  Future<SearchResults> search(String query) async {
    final response = await _api.get('/search', query: {'q': query});
    if (response.statusCode != 200) {
      throw UnexpectedResponseException(
        'Unexpected status ${response.statusCode}: ${response.body}',
        statusCode: response.statusCode,
      );
    }
    try {
      return searchResultsFromJson(response.json);
    } on FormatException catch (e) {
      throw UnexpectedResponseException('Malformed response: ${e.message}');
    }
  }
}

SearchResults searchResultsFromJson(Map<String, Object?> json) => SearchResults(
  communities: [
    for (final item in jsonObjects(json['communities'], 'Communities'))
      communityFromJson(item),
  ],
  events: [
    for (final item in jsonObjects(json['events'], 'Events'))
      eventFromJson(item),
  ],
);
