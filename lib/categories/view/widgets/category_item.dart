import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/categories/data/models/categories_model.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/shared/theme/theme_cubit.dart';

class CategoryItem extends StatelessWidget {
  final int index;
  final CategoriesModel category;
  const CategoryItem({super.key, required this.index, required this.category});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currenttheme = context.watch<ThemeCubit>().state;
    final isLight = currenttheme == ThemeMode.light;
    return Container(
      height: MediaQuery.of(context).size.height * 0.244,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.0),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Image.asset(
            isLight
                ? 'asset/images/dark/${category.imagepath}'
                : 'asset/images/${category.imagepath}',
            width: double.infinity,
            fit: BoxFit.fill,
            matchTextDirection: true,
          ),
          Positioned.directional(
            textDirection: Directionality.of(context),
            top: 50.0,
            end: index.isEven ? 38.0 : null,
            start: index.isOdd ? 38.0 : null,
            child: Text(
              l10n.categoryName(category.name.toLowerCase()),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
