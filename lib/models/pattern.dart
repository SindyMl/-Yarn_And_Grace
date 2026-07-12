class Pattern {
  final String name;
  final String category;
  final String difficulty;
  final String timeEstimate;
  final String yarnRequirements;
  final List<String> instructions;

  Pattern({
    required this.name,
    required this.category,
    required this.difficulty,
    required this.timeEstimate,
    required this.yarnRequirements,
    required this.instructions,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'difficulty': difficulty,
      'timeEstimate': timeEstimate,
      'yarnRequirements': yarnRequirements,
      'instructions': instructions,
    };
  }

  factory Pattern.fromMap(Map<dynamic, dynamic> map) {
    return Pattern(
      name: map['name'] as String,
      category: map['category'] as String,
      difficulty: map['difficulty'] as String,
      timeEstimate: map['timeEstimate'] as String,
      yarnRequirements: map['yarnRequirements'] as String,
      instructions: List<String>.from(map['instructions'] as Iterable),
    );
  }
}
