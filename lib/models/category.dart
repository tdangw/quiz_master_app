class QuizCategory {
  final int? id;
  final String name;
  final String iconCode;
  final int? parentId;

  QuizCategory({this.id, required this.name, required this.iconCode, this.parentId});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'iconCode': iconCode,
      'parentId': parentId,
    };
  }

  factory QuizCategory.fromMap(Map<String, dynamic> map) {
    return QuizCategory(
      id: map['id'],
      name: map['name'],
      iconCode: map['iconCode'],
      parentId: map['parentId'],
    );
  }
}
