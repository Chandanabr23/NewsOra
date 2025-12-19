import 'package:webfeed/webfeed.dart';
import 'package:http/http.dart' as http;
import '../../models/article_model.dart';
import 'package:xml/xml.dart';

class RssNewsService {
  Future<List<Article>> fetchFromRss(String url) async {
    try {
      final response = await http.get(Uri.parse(url), headers: {
        'User-Agent': 'NewsOraApp/1.0',
      });

      if (response.statusCode != 200 || response.body.isEmpty) return [];

      final feed = RssFeed.parse(response.body);
      final document = XmlDocument.parse(response.body);

      return feed.items?.map((item) {
        String? image;

        if (item.enclosure?.url != null) {
          image = item.enclosure!.url;
        }

        //  Check media:content inside current <item>
        if (image == null) {
          final itemNode = document.findAllElements('item').firstWhere(
              (node) => node.findElements('title').first.text == item.title,
              orElse: () => XmlElement(XmlName('item')));
          final mediaContent = itemNode.findElements('media:content');
          if (mediaContent.isNotEmpty) {
            image = mediaContent.first.getAttribute('url');
          }
        }

        //  Check media:thumbnail inside current <item>
        if (image == null) {
          final itemNode = document.findAllElements('item').firstWhere(
              (node) => node.findElements('title').first.text == item.title,
              orElse: () => XmlElement(XmlName('item')));
          final mediaThumb = itemNode.findElements('media:thumbnail');
          if (mediaThumb.isNotEmpty) {
            image = mediaThumb.first.getAttribute('url');
          }
        }

        return Article(
          title: item.title ?? '',
          link: item.link ?? '',
          source: feed.title ?? '',
          publishedAt: item.pubDate ?? DateTime.now(),
          image: image,
        );
      }).toList() ?? [];
    } catch (e) {
      print('RSS parse error: $e');
      return [];
    }
  }
}
