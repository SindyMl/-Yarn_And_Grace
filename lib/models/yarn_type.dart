class YarnType {
  final String name;
  final String weight;
  final String textureDescription;
  final List<String> feelTags;
  final List<String> suitableSeasons;
  final List<String> commonUses;

  YarnType({
    required this.name,
    required this.weight,
    required this.textureDescription,
    required this.feelTags,
    required this.suitableSeasons,
    required this.commonUses,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'weight': weight,
      'textureDescription': textureDescription,
      'feelTags': feelTags,
      'suitableSeasons': suitableSeasons,
      'commonUses': commonUses,
    };
  }

  factory YarnType.fromMap(Map<dynamic, dynamic> map) {
    return YarnType(
      name: map['name'] as String,
      weight: map['weight'] as String,
      textureDescription: map['textureDescription'] as String,
      feelTags: List<String>.from(map['feelTags'] as Iterable),
      suitableSeasons: List<String>.from(map['suitableSeasons'] as Iterable),
      commonUses: List<String>.from(map['commonUses'] as Iterable),
    );
  }
}
