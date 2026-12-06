import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/news/view/widegts/News.Item.dart';
import 'package:news/news/view_model/news_states.dart';
import 'package:news/news/view_model/news_view_model.dart';
import 'package:news/shared/service_locator.dart';
import 'package:news/shared/theme/app_theme.dart';
import 'package:news/shared/widgets/Error_indactor.dart';
import 'package:news/shared/widgets/Loading_indactor.dart';
import 'package:news/sources/view/widgets/tab_item.dart';
import 'package:news/sources/viewmodel/sources_states.dart';
import 'package:news/sources/viewmodel/sources_view_model.dart';

class NewsView extends StatefulWidget {
  const NewsView({super.key, required this.categoryId});
  final String categoryId;
  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int selectedIndex = 0;
  String query = '';
  final sourcesViewModel = ServiceLocator.sourcesViewModel;
  final newsViewModel = ServiceLocator.newsViewModel;

  // get apiService => null;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SourcesViewModel>(
          create: (context) => sourcesViewModel..getSources(widget.categoryId),
        ),
        BlocProvider<NewsViewModel>(
          create: (context) => newsViewModel,
        ),
      ],
      child: BlocConsumer<SourcesViewModel, SourcesStates>(
        listener: (context, state) {
          if (state is SourcesSuccess && state.sources.isNotEmpty) {
            newsViewModel.getNews(state.sources[selectedIndex].id!);
          }
        },

        builder: (_, state) {
          if (state is SourcesLoading) {
            return const LoadingIndactor();
          } else if (state is SourcesError) {
            return ErrorIndactor(state.error);
          } else if (state is SourcesSuccess) {
            final sources = state.sources;
            query.isEmpty
                ? newsViewModel.getNews(sources[selectedIndex].id!)
                : newsViewModel.getNews(query);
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
                  child: BlocBuilder<NewsViewModel, NewsStates>(
                    builder: (_, state) {
                      if (state is NewsLoading) {
                        return const LoadingIndactor();
                      } else if (state is NewsError) {
                        return ErrorIndactor(state.error);
                      } else if (state is NewsSuccess) {
                        final newsList = state.newsList;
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
                      } else {
                        return const SizedBox();
                      }
                    },
                  ),
                ),
              ],
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
