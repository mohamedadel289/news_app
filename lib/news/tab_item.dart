import 'package:flutter/material.dart';
import 'package:news/models/Source_model.dart';

class TabItem extends StatelessWidget {
  SourceModel source;
  bool isSelected;
  TabItem({super.key, required this.source, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final TextTheme theme = Theme.of(context).textTheme;
    return Text(
      source.name,
      style: isSelected ? theme.headlineMedium : theme.headlineSmall,
    );
  }
}
