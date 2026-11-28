import 'package:flutter/material.dart';
import 'package:news/api/api_service.dart';
import 'package:news/app_theme.dart';
import 'package:news/news/News.Item.dart';
import 'package:news/sources/view/widgets/tab_item.dart';
import 'package:news/sources/viewmodel/sources_view_model.dart';
import 'package:news/widgets/Error_indactor.dart';
import 'package:news/widgets/Loading_indactor.dart';
import 'package:provider/provider.dart';

class NewsView extends StatefulWidget {
  const NewsView({super.key, required this.categoryId});
  final String categoryId;
  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int selectedIndex = 0;
  String query = '';
  final sourcesViewModel = SourcesViewModel();

  @override
  void initState() {
    super.initState();
    sourcesViewModel.getSources(widget.categoryId);
  }

  // get apiService => null;
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => sourcesViewModel,
      child: Consumer<SourcesViewModel>(
        builder: (_, viewModel, _) {
          if (viewModel.isLoading) {
            return const LoadingIndactor();
          } else if (viewModel.errrorMessage != null) {
            return ErrorIndactor(viewModel.errrorMessage!);
          } else {
            final sources = viewModel.sources;
            return Column(
              children: [
                DefaultTabController(
                  length: sources.length,
                  child: TabBar(
                    isScrollable: true,
                    dividerColor: Colors.transparent,
                    indicatorColor: AppTheme.white,
                    tabAlignment: .start,
                    labelPadding: const EdgeInsetsDirectional.only(end: 16.0),
                    padding: const EdgeInsetsDirectional.only(start: 16.0),
                    onTap: (index) {
                      if (selectedIndex == index) return;
                      if (selectedIndex != index) {
                        setState(() {
                          selectedIndex = index;
                        });
                      }
                    },
                    tabs: sources
                        .map(
                          (source) => TabItem(
                            source: source,
                            isSelected:
                                selectedIndex == sources.indexOf(source),
                          ),
                        )
                        .toList(),
                  ),
                ),

                const SizedBox(height: 25.0),
                Expanded(
                  child: FutureBuilder(
                    future: query.isEmpty
                        ? ApiService.getNews(sources[selectedIndex].id!)
                        : ApiService.searchNews(query),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const LoadingIndactor();
                      } else if (snapshot.hasError ||
                          snapshot.data?.status != 'ok') {
                        return const ErrorIndactor();
                      } else {
                        final newsList = snapshot.data?.NewsList ?? [];
                        return ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 18.0,
                          ),
                          itemBuilder: (context, index) {
                            return NewsItem(news: newsList[index]);
                          },
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 16.0),
                          itemCount: newsList.length,
                        );
                      }
                    },
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
