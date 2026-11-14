class SourceModel {
  String id;
  String name;

  SourceModel({
    required this.id,
    required this.name,
  });
  static List<SourceModel> sources = List.generate(
    10,
    (index) => SourceModel(
      id: '',
      name: 'Source ${index + 1}',
    ),
  );
}
