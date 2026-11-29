import 'package:flutter/material.dart';
import 'package:news/api/api_service.dart';
import 'package:news/news/data/models/news_responses.dart';
import 'package:news/news/view/widegts/news_webview.dart';
import 'package:news/shared/theme/app_theme.dart';

class NewSearchDelegate extends SearchDelegate {
  @override
  String? get searchFieldLabel => 'ابحث عن أخبار';

  @override
  TextStyle? get searchFieldStyle =>
      const TextStyle(color: Colors.white, fontSize: 18);

  @override
  ThemeData appBarTheme(BuildContext context) {
    return AppTheme.searchTheme;
  }

  @override
  List<Widget>? buildActions(BuildContext contexet) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) => query.isEmpty
      ? Center(
          child: Text('search for $query'),
        )
      : buildResults(context);

  @override
  Widget buildResults(BuildContext context) {
    return FutureBuilder<NewsResponses>(
      future: ApiService.searchNews(query),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}'),
          );
        }

        final articles = snapshot.data?.NewsList ?? [];

        if (articles.isEmpty) {
          return const Center(
            child: Text('No results found.'),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: articles.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final article = articles[index];
            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF171717),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF4A4A4A),
                ),
              ),
              child: InkWell(
                onTap: () {
                  if (article.url == null || article.url!.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('رابط المقال غير متاح'),
                      ),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NewsWebview(news: article),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      article.urlToImage ?? '',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 200,
                          width: double.infinity,
                          color: Colors.grey.shade300,
                          child: const Icon(
                            Icons.broken_image,
                            size: 48,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                    Text(
                      article.title ?? '',
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      article.description?.toString() ?? '',
                      style: const TextStyle(
                        color: AppTheme.grey,
                        fontSize: 14,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
