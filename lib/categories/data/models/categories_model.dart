class CategoriesModel {
  final String id;
  final String name;
  final String imagepath;

  const CategoriesModel({
    required this.name,
    required this.imagepath,
    required this.id,
  });

  static List<CategoriesModel> getCategories() {
    return <CategoriesModel>[
      const CategoriesModel(
        id: 'general',
        name: 'General',
        imagepath: 'general.png',
      ),
      const CategoriesModel(
        id: 'business',
        name: 'Business',
        imagepath: 'busniess.png',
      ),
      const CategoriesModel(
        id: 'sports',
        name: 'Sports',
        imagepath: 'sport.png',
      ),
      const CategoriesModel(
        id: 'technology',
        name: 'Technology',
        imagepath: 'technology.png',
      ),
      const CategoriesModel(
        id: 'entertainment',
        name: 'Entertainment',
        imagepath: 'entertainment.png',
      ),
      const CategoriesModel(
        id: 'health',
        name: 'Health',
        imagepath: 'health.png',
      ),
      const CategoriesModel(
        id: 'science',
        name: 'Science',
        imagepath: 'science.png',
      ),
    ];
  }
}
