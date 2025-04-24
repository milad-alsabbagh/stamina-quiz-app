abstract class QuizState {}

final class QuizInitial extends QuizState {}

final class CheckAnswerState extends QuizState {}

final class CorrectAnswerState extends QuizState {}

final class WrongAnswerState extends QuizState {}
