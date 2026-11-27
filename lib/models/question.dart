class Question {
  final int? id;
  final int categoryId;
  final String questionText;
  final String options; // Stored as JSON string
  final int correctOptionIndex;

  Question({
    this.id,
    required this.categoryId,
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categoryId': categoryId,
      'questionText': questionText,
      'options': options,
      'correctOptionIndex': correctOptionIndex,
    };
  }

  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      id: map['id'],
      categoryId: map['categoryId'],
      questionText: map['questionText'],
      options: map['options'],
      correctOptionIndex: map['correctOptionIndex'],
    );
  }
}
