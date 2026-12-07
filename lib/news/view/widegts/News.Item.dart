import 'package:material_ui/material_ui.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/news/data/models/News.dart';
import 'package:news/news/view/widegts/news_webview.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';

class NewsItem extends StatelessWidget {
  final News news;
  static const fallbackUrl =
      'https://t4.ftcdn.net/jpg/05/97/47/95/360_F_597479556_7bbQ7t4Z8k3xbAloHFHVdZIizWK1PdOo.jpg';
  const NewsItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final TextTheme theme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    return InkWell(
      onTap: () {
        showAppBottomSheet(context);
      },
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: Theme.of(context).appBarTheme.foregroundColor ?? Colors.white,
            width: 1.0,
          ),
        ),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                news.urlToImage ?? NewsItem.fallbackUrl,
                height: MediaQuery.of(context).size.height * 0.25,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: MediaQuery.of(context).size.height * 0.25,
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
            ),
            const SizedBox(height: 10.0),
            Text(
              news.title ?? '',
              style: theme.headlineMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10.0),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.byline(news.source?.name ?? l10n.unknownSource),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.titleSmall,
                  ),
                ),
                const SizedBox(width: 10.0),
                if (news.publishedAt != null)
                  Text(
                    timeago.format(news.publishedAt!),
                    style: theme.titleSmall,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void showAppBottomSheet(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              // height: size.height * 0.5,
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        news.urlToImage ?? NewsItem.fallbackUrl,
                        fit: BoxFit.cover,
                        height: size.height * 0.25,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: size.height * 0.25,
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
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      news.title ?? '',
                      style: theme.headlineMedium?.copyWith(
                        color: Colors.black,
                      ),
                      // maxLines: 2,
                      // overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      news.description ?? '',
                      style: theme.titleSmall?.copyWith(
                        color: Colors.black,
                      ),
                      // maxLines: 2,
                      // overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16.0),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        minimumSize: const Size(double.infinity, 48),
                        backgroundColor: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NewsWebview(
                              news: news,
                            ),
                          ),
                        );
                      }, //news.url == null ? null : _launchUrl,

                      child: Text(
                        l10n.viewFullArticle,
                        style: theme.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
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

  Future<void> _launchUrl() async {
    final ok = await launchUrl(
      Uri.parse(news.url!),
      mode: LaunchMode.externalApplication,
    );
    if (!ok) throw Exception('Could not launch ${news.url!}');
  }
}
