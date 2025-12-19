import 'package:flutter/material.dart';
import 'package:newsora/core/constants/rss_sources.dart';
import 'package:provider/provider.dart';
import '../../providers/news_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import 'widgets/article_card.dart';
import 'news_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<NewsProvider>().loadNews();
  });
}


  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('NewsOra'),
        actions: [
          IconButton(icon: const Icon(Icons.brightness_6), onPressed: () => context.read<ThemeProvider>().toggle()),
          IconButton(icon: const Icon(Icons.logout), onPressed: () => context.read<AuthProvider>().logout()),
        ],
      ),
      body: Column(
        children: [
            Padding(
            padding: const EdgeInsets.all(15),
            child: Align(
              alignment: Alignment.centerLeft,
              child: DropdownButton<String>(
              value: provider.country,
              items: RssSources.sources.keys
                .map((c) => DropdownMenuItem(value: c, child: Text(c.toUpperCase())))
                .toList(),
              onChanged: (val) {
                if (val != null) provider.updateCountry(val);
              },
              ),
            ),
            ),
          Expanded(
            child: provider.loading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: () => provider.loadNews(),
                    child: ListView.builder(
                      itemCount: provider.articles.length,
                      itemBuilder: (_, i) {
                        final article = provider.articles[i];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => NewsDetailsScreen(article)),
                            );
                          },
                          child: ArticleCard(article),
                        );
                      },
                    ),
                  ),
          )
        ],
      ),
    );
  }
}
