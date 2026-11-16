import 'package:flutter/material.dart';
import 'package:news/app_theme.dart';
import 'package:news/models/Source_model.dart';
import 'package:news/news/News.Item.dart';
import 'package:news/news/tab_item.dart';

class NewsView extends StatefulWidget {
  const NewsView({super.key});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: SourceModel.sources.length,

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
            tabs: SourceModel.sources
                .map(
                  (source) => TabItem(
                    source: source,
                    isSelected:
                        selectedIndex == SourceModel.sources.indexOf(source),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 25.0),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 18.0,
            ),
            itemBuilder: (context, index) {
              return const NewsItem();
            },
            separatorBuilder: (context, index) => const SizedBox(height: 16.0),
            itemCount: 10,
          ),
        ),
      ],
    );
  }
}
