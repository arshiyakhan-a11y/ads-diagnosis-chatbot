import 'dart:convert';
import 'package:http/http.dart' as http;

class YouTubeAPI {
  static const String apiKey = 'AIzaSyDJWDv87iwBxgHU3hhPwm9f_6MI1a6zhNE'; // Replace with your own key
  static const String baseUrl = 'https://www.googleapis.com/youtube/v3/search';

  // Fetch motivational videos (up to 'total' count)
  static Future<List<Map<String, String>>> fetchAllTrendingVideos({int total = 100}) async {
    List<Map<String, String>> allVideos = [];
    String? nextPageToken;
    int fetched = 0;

    while (fetched < total) {
      final url = Uri.parse(
        '$baseUrl?part=snippet&q=motivational%20videos&type=video&maxResults=50&key=$apiKey${nextPageToken != null ? '&pageToken=$nextPageToken' : ''}',
      );

      final response = await http.get(url);
      if (response.statusCode != 200) break;

      final data = json.decode(response.body);
      final items = data['items'] as List;
      nextPageToken = data['nextPageToken'];

      final videos = items.map<Map<String, String>>((item) {
        return {
          'title': item['snippet']['title'],
          'videoId': item['id']['videoId'],
          'thumbnail': item['snippet']['thumbnails']['high']['url'],
        };
      }).toList();

      allVideos.addAll(videos);
      fetched += videos.length;

      if (nextPageToken == null) break; // No more pages
    }

    return allVideos.take(total).toList(); // Make sure we only return requested count
  }

  // Fetch relaxing sounds videos (up to 'total' count)
  static Future<List<Map<String, String>>> fetchRelaxingSounds({required int total}) async {
    List<Map<String, String>> allVideos = [];
    String? nextPageToken;
    int fetched = 0;
    const String relaxingQuery = 'relaxing sounds';

    while (fetched < total) {
      final url = Uri.parse(
        '$baseUrl?part=snippet&q=${Uri.encodeQueryComponent(relaxingQuery)}&type=video&maxResults=50&key=$apiKey${nextPageToken != null ? '&pageToken=$nextPageToken' : ''}',
      );

      final response = await http.get(url);
      if (response.statusCode != 200) break;

      final data = json.decode(response.body);
      final items = data['items'] as List;
      nextPageToken = data['nextPageToken'];

      final videos = items.map<Map<String, String>>((item) {
        return {
          'title': item['snippet']['title'],
          'videoId': item['id']['videoId'],
          'thumbnail': item['snippet']['thumbnails']['high']['url'],
        };
      }).toList();

      allVideos.addAll(videos);
      fetched += videos.length;

      if (nextPageToken == null) break; // No more pages
    }

    return allVideos.take(total).toList(); // Limit to requested count
  }
}
