class Stitch {
  final String name;
  final String difficulty;
  final String category;
  final List<String> steps;
  final List<String> mediaReferences;

  Stitch({
    required this.name,
    required this.difficulty,
    required this.category,
    required this.steps,
    required this.mediaReferences,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'difficulty': difficulty,
      'category': category,
      'steps': steps,
      'mediaReferences': mediaReferences,
    };
  }

  factory Stitch.fromMap(Map<dynamic, dynamic> map) {
    return Stitch(
      name: map['name'] as String,
      difficulty: map['difficulty'] as String,
      category: map['category'] as String,
      steps: List<String>.from(map['steps'] as Iterable),
      mediaReferences: List<String>.from(map['mediaReferences'] as Iterable),
    );
  }
}
