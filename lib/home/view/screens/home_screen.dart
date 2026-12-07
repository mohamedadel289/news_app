import 'package:material_ui/material_ui.dart';
import 'package:news/categories/data/models/categories_model.dart';
import 'package:news/categories/view/widgets/categories_veiw.dart';
import 'package:news/home/view/widgets/home_drawer.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/news/view/widegts/news_veiw.dart';
import 'package:news/search/view/search_delegate.dart';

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
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: NewSearchDelegate(searchFieldLabel: l10n.searchHint),
              );
            },
          ),
        ],
        title: Text(
          selectedCategory == null
              ? l10n.home
              : l10n.categoryName(selectedCategory!.id),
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
