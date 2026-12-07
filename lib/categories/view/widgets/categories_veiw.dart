import 'package:material_ui/material_ui.dart';
import 'package:news/categories/data/models/categories_model.dart';
import 'package:news/categories/view/widgets/category_item.dart';
import 'package:news/l10n/app_localizations.dart';

class CategoriesView extends StatelessWidget {
  final void Function(CategoriesModel) onCategorySelected;
  const CategoriesView({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: Text(
              '${l10n.homeGreeting}\n${l10n.homeSubtitle}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (_, index) {
                final CategoriesModel category =
                    CategoriesModel.getCategories()[index];
                return GestureDetector(
                  onTap: () {
                    onCategorySelected(category);
                  },
                  child: CategoryItem(
                    index: index,
                    category: category,
                  ),
                );
              },
              itemCount: CategoriesModel.getCategories().length,
              // shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (context, index) =>
                  const SizedBox(height: 16.0),
            ),
          ),
        ],
      ),
    );
  }
}
