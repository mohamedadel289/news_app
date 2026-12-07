import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/news/data/models/News.dart';
import 'package:news/news/view/widegts/news_webview.dart';
import 'package:news/search/view_model/search_states.dart';
import 'package:news/search/view_model/search_view_model.dart';
import 'package:news/shared/service_locator.dart';
import 'package:news/shared/theme/app_theme.dart';
import 'package:news/shared/widgets/Error_indactor.dart';
import 'package:news/shared/widgets/Loading_indactor.dart';

class NewSearchDelegate extends SearchDelegate {
  NewSearchDelegate({super.searchFieldLabel});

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
  Widget buildSuggestions(BuildContext context) => Center(
    child: Text(AppLocalizations.of(context)!.searchPrompt),
  );

  // Provider creates the view model and disposes it when the query changes.
  @override
  Widget buildResults(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocProvider(
      key: ValueKey(query),
      create: (_) => ServiceLocator.searchViewModel..searchNews(query),
      child: BlocBuilder<SearchViewModel, SearchStates>(
        builder: (context, state) {
          if (state is SearchLoading) {
            return const LoadingIndactor();
          } else if (state is SearchError) {
            return ErrorIndactor(state.error);
          } else if (state is SearchSuccess) {
            if (state.newsList.isEmpty) {
              return Center(child: Text(l10n.noSearchResults));
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.newsList.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (_, i) => _NewsCard(article: state.newsList[i]),
            );
          }
          return const SizedBox.shrink();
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
            SnackBar(
              content: Text(AppLocalizations.of(context)!.articleLinkUnavailable),
            ),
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
