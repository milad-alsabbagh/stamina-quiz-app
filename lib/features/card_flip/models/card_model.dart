class CardModel {
  final String imagePath;
  final int id;
  bool isFlipped;

  CardModel({
    required this.id,
    required this.imagePath,
    this.isFlipped = false,
  });
  CardModel copyWith({
    int? id,
    String? imagePath,
    bool? isFlipped,
  }) {
    return CardModel(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
      isFlipped: isFlipped ?? this.isFlipped,
    );
  }

  @override
  String toString() {
    // TODO: implement toString
    return 'id: ${id.toString()} isFlipping: $isFlipped ';
  }
}
