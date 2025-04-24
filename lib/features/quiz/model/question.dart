class Answer {
  final String answerText;
  final bool trueFalse;
  const Answer({required this.answerText, required this.trueFalse});
}

class Question {
  final String question;
  final List<Answer> answers;

  const Question({required this.question, required this.answers});
}
