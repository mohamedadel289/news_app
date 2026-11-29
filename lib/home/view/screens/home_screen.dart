import 'package:flutter/material.dart';
import 'package:news/categories/categories_veiw.dart';
import 'package:news/drawer/home_drawer.dart';
import 'package:news/models/categories_model.dart';
import 'package:news/news/view/widegts/news_veiw.dart';
import 'package:news/widgets/SearchDelegate.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoriesModel? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: NewSearchDelegate(),
              );
            },
          ),
        ],
        title: Text(
          selectedCategory == null ? 'Home' : selectedCategory!.name,
        ),
      ),
      drawer: HomeDrawer(onHomePressed: onBackPressed),
      body: selectedCategory == null
          ? CategoriesView(onCategorySelected: oncategorySelected)
          : NewsView(
              categoryId: selectedCategory!.id,
            ),
    );
  }

  void oncategorySelected(CategoriesModel category) {
    selectedCategory = category;
    setState(() {});
  }

  void onBackPressed() {
    if (selectedCategory == null) return;
    selectedCategory = null;
    setState(() {});
  }
}
