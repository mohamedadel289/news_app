import 'package:material_ui/material_ui.dart';
import 'package:news/categories/data/models/categories_model.dart';

class CategoryItem extends StatelessWidget {
  final int index;
  final CategoriesModel category;
  const CategoryItem({super.key, required this.index, required this.category});

  @override
  Widget build(BuildContext context) {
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
            'asset/images/${category.imagepath}',
            width: double.infinity,
            fit: BoxFit.fill,
          ),
          Positioned.directional(
            textDirection: Directionality.of(context),
            top: 50.0,
            end: index.isEven ? 38.0 : null,
            start: index.isOdd ? 38.0 : null,
            child: Text(
              category.name,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
