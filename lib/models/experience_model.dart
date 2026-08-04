class ExperienceModel {
  final String title;
  final String organization;
  final String duration;
  final String description;
  final String type; // 'education', 'volunteering', 'certification'

  ExperienceModel({
    required this.title,
    required this.organization,
    required this.duration,
    required this.description,
    required this.type,
  });
}
