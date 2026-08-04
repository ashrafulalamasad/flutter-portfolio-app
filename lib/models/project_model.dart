class ProjectModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final List<String> techStack;
  final String? liveUrl;
  final String? sourceUrl;

  ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.techStack,
    this.liveUrl,
    this.sourceUrl,
  });
}
