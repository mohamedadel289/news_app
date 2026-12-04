import 'package:material_ui/material_ui.dart';
import 'package:news/sources/date/models/source.dart';

class TabItem extends StatelessWidget {
  Source source;
  bool isSelected;
  TabItem({super.key, required this.source, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final TextTheme theme = Theme.of(context).textTheme;
    return Text(
      source.name ?? '',
      style: isSelected ? theme.headlineMedium : theme.headlineSmall,
    );
  }
}
