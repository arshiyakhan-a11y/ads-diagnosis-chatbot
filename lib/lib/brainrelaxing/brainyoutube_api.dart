import 'package:http/http.dart' as http;
import 'dart:convert';

class YouTubeAPI {
  static const String apiKey = 'AIzaSyDJWDv87iwBxgHU3hhPwm9f_6MI1a6zhNE'; // Replace with your API key
  static const String searchUrl = 'https://www.googleapis.com/youtube/v3/search';
  static const String videosUrl = 'https://www.googleapis.com/youtube/v3/videos';

  static Future<List<Map<String, String>>> fetchRelaxingSounds({int total = 20}) async {
    // 1. Fetch video list by search
    final searchUri = Uri.parse('$searchUrl?part=snippet&type=video&maxResults=$total&q=relaxing+sounds&key=$apiKey');
    final searchResponse = await http.get(searchUri);

    if (searchResponse.statusCode != 200) {
      throw Exception('Failed to fetch relaxing sounds');
    }

    final searchData = json.decode(searchResponse.body);
    final List items = searchData['items'];

    // Extract video IDs to fetch durations
    final videoIds = items.map((item) => item['id']['videoId']).join(',');

    // 2. Fetch video details including duration
    final videosUri = Uri.parse('$videosUrl?part=contentDetails&id=$videoIds&key=$apiKey');
    final videosResponse = await http.get(videosUri);

    if (videosResponse.statusCode != 200) {
      throw Exception('Failed to fetch video details');
    }

    final videosData = json.decode(videosResponse.body);
    final List videoItems = videosData['items'];

    // Map videoId to duration for quick lookup
    final durationMap = <String, String>{};
    for (var video in videoItems) {
      final id = video['id'];
      final duration = video['contentDetails']['duration']; // ISO 8601 duration
      durationMap[id] = _parseDuration(duration);
    }

    // 3. Combine data into a list of maps
    return items.map<Map<String, String>>((item) {
      final videoId = item['id']['videoId'];
      final snippet = item['snippet'];

      return {
        'videoId': videoId,
        'title': snippet['title'],
        'thumbnail': snippet['thumbnails']['high']['url'],
        'duration': durationMap[videoId] ?? 'N/A',
      };
    }).toList();
  }

  // Helper: Convert ISO 8601 duration (e.g. PT3M15S) to mm:ss format
  static String _parseDuration(String isoDuration) {
    final regex = RegExp(r'PT(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?');
    final match = regex.firstMatch(isoDuration);

    if (match == null) return '0:00';

    final hours = int.tryParse(match.group(1) ?? '0') ?? 0;
    final minutes = int.tryParse(match.group(2) ?? '0') ?? 0;
    final seconds = int.tryParse(match.group(3) ?? '0') ?? 0;

    final totalMinutes = hours * 60 + minutes;
    final secondsStr = seconds.toString().padLeft(2, '0');

    return '$totalMinutes:$secondsStr';
  }
}
