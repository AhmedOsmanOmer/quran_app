class VerseModel {
  final int id;
  final String text;

  const VerseModel({required this.id, required this.text});

  factory VerseModel.fromJson(Map<String, dynamic> json) => VerseModel(
        id: json['id'] as int,
        text: json['text'] as String,
      );
}
