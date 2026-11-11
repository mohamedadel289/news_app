import 'package:flutter/material.dart';
import 'package:news/models/categories_model.dart';
import 'package:news/categories/category_item.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: Text(
              'Good Morning\nHere is Some News For You',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (_, index) => CategoryItem(
                index: index,
                category: CategoriesModel.getCategories()[index],
              ),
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
