class BadgeModel {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final bool isUnlocked;
  final String condition;

  BadgeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    this.isUnlocked = false,
    required this.condition,
  });

  BadgeModel copyWith({bool? isUnlocked}) {
    return BadgeModel(
      id: id,
      title: title,
      description: description,
      emoji: emoji,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      condition: condition,
    );
  }
}
