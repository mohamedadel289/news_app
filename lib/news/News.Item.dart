import 'package:flutter/material.dart';
import 'package:news/models/news_responses/News.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsItem extends StatelessWidget {
  final News news;
  const NewsItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final DateTime fifteenAgo = DateTime.now().subtract(
      const Duration(hours: 15),
    );
    final TextTheme theme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: Colors.white,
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
              news.urlToImage ?? 'https://www.google.com/imgres?q=no%20image&imgurl=https%3A%2F%2Fstatic.vecteezy.com%2Fsystem%2Fresources%2Fthumbnails%2F022%2F059%2F000%2Fsmall_2x%2Fno-image-available-icon-vector.jpg&imgrefurl=https%3A%2F%2Fwww.vecteezy.com%2Fvector-art%2F22059000-no-image-available-icon&docid=dtNhUyRFiL26eM&tbnid=SUoeLPW0M2iQuM&vet=12ahUKEwj1yvXWvJKYAxXNm_0HHfseIK8QnPAOegQIOBAA..i&w=700&h=700&hcb=2&ved=2ahUKEwj1yvXWvJKYAxXNm_0HHfseIK8QnPAOegQIOBAA',
              height: MediaQuery.of(context).size.height * 0.25,
              width: double.infinity,
              fit: BoxFit.cover,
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
                  'By : ${news.source?.name ?? 'Unknown'}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.titleSmall,
                ),
              ),
              const SizedBox(width: 10.0),
              Text(
                timeago.format(news.publishedAt ?? DateTime.now()),
                style: theme.titleSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
