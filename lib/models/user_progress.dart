class UserProgress {
  final List<String> completedStitches;
  final List<String> savedPatterns;
  final String currentLesson;

  UserProgress({
    required this.completedStitches,
    required this.savedPatterns,
    required this.currentLesson,
  });

  Map<String, dynamic> toMap() {
    return {
      'completedStitches': completedStitches,
      'savedPatterns': savedPatterns,
      'currentLesson': currentLesson,
    };
  }

  factory UserProgress.fromMap(Map<dynamic, dynamic> map) {
    return UserProgress(
      completedStitches: List<String>.from(map['completedStitches'] as Iterable),
      savedPatterns: List<String>.from(map['savedPatterns'] as Iterable),
      currentLesson: map['currentLesson'] as String,
    );
  }
}
