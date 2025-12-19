class RssSources {
  static const Map<String, Map<String, String>> sources = {
    'us': {
      'general': 'https://feeds.bbci.co.uk/news/world/us_and_canada/rss.xml',
      'technology': 'https://feeds.bbci.co.uk/news/technology/rss.xml',
    },
    'india': {
      'general': 'https://feeds.feedburner.com/ndtvnews-top-stories',
      'technology': 'https://feeds.feedburner.com/gadgets360-latest',
    },
    'world': {
      'general': 'https://feeds.bbci.co.uk/news/world/rss.xml',
      'technology': 'https://feeds.bbci.co.uk/news/technology/rss.xml',
    },
  };
}
