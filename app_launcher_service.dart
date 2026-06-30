import 'package:url_launcher/url_launcher.dart';

class AppLauncherService {
  Future<bool> openApp({required String target, String? query}) async {
    Uri url;
    final encodedQuery = query != null ? Uri.encodeComponent(query) : '';

    switch (target.toLowerCase()) {
      case 'youtube':
        url = Uri.parse(
          'https://www.youtube.com${query != null ? "/results?search_query=$encodedQuery" : ""}',
        );
        break;
      case 'maps':
        url = Uri.parse(
          'https://www.google.com/maps${query != null ? "/search/$encodedQuery" : ""}',
        );
        break;
      default:
        url = Uri.parse(
          'https://www.google.com/search?q=${encodedQuery.isEmpty ? Uri.encodeComponent(target) : encodedQuery}',
        );
    }

    if (await canLaunchUrl(url)) {
      return await launchUrl(url, mode: LaunchMode.externalApplication);
    }
    return false;
  }

  Future<bool> searchWeb(String query) async {
    return openApp(target: 'google', query: query);
  }
}
