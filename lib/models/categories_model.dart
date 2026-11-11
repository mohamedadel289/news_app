class CategoriesModel {
  String id;
  String name;
  String imagepath;

  CategoriesModel({
    required this.name,
    required this.imagepath,
    required this.id,
  });

  static List<CategoriesModel> getCategories() {
    return <CategoriesModel>[
      CategoriesModel(
        id: '',
        name: 'General',
        imagepath: 'general.png',
      ),
      CategoriesModel(
        id: '',
        name: 'Business',
        imagepath: 'busniess.png',
      ),
      CategoriesModel(
        id: '',
        name: 'Sports',
        imagepath: 'sport.png',
      ),
      CategoriesModel(
        id: '',
        name: 'Technology',
        imagepath: 'technology.png',
      ),
      CategoriesModel(
        id: '',
        name: 'Entertainment',
        imagepath: 'entertainment.png',
      ),
      CategoriesModel(
        id: '',
        name: 'Health',
        imagepath: 'health.png',
      ),
      CategoriesModel(
        id: '',
        name: 'Science',
        imagepath: 'science.png',
      ),
    ];
  }
}
