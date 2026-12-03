import 'package:material_ui/material_ui.dart';
import 'package:news/news/data/models/News.dart';
import 'package:news/news/view/widegts/news_webview.dart';
import 'package:news/search/view_model/search_view_model.dart';
import 'package:news/shared/theme/app_theme.dart';
import 'package:provider/provider.dart';

class NewSearchDelegate extends SearchDelegate {
  @override
  String? get searchFieldLabel => 'ابحث عن أخبار';

  @override
  TextStyle? get searchFieldStyle =>
      const TextStyle(color: Colors.white, fontSize: 18);

  @override
  ThemeData appBarTheme(BuildContext context) => AppTheme.searchTheme;

  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => close(context, ''),
  );

  @override
  Widget buildSuggestions(BuildContext context) =>
      const Center(child: Text('اكتب واضغط بحث'));

  // Provider creates the view model and disposes it when the query changes.
  @override
  Widget buildResults(BuildContext context) {
    return ChangeNotifierProvider(
      key: ValueKey(query),
      create: (_) => SearchViewModel()..searchNews(query),
      child: Consumer<SearchViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (vm.errorMessage != null) {
            return Center(child: Text('Error: ${vm.errorMessage}'));
          }
          if (vm.newsList.isEmpty) {
            return const Center(child: Text('No results found.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: vm.newsList.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (_, i) => _NewsCard(article: vm.newsList[i]),
          );
        },
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({required this.article});

  final News article;

  @override
  Widget build(BuildContext context) {
    final imageUrl = article.urlToImage;

    return InkWell(
      onTap: () {
        if (article.url == null || article.url!.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('رابط المقال غير متاح')),
          );
          return;
        }
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => NewsWebview(news: article)),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF171717),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF4A4A4A)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey.shade300,
              child: (imageUrl == null || imageUrl.isEmpty)
                  ? const Icon(Icons.broken_image, size: 48, color: Colors.grey)
                  : Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.broken_image,
                        size: 48,
                        color: Colors.grey,
                      ),
                    ),
            ),
            const SizedBox(height: 8),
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
              style: const TextStyle(color: AppTheme.grey, fontSize: 14),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
