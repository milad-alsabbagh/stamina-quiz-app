import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/core/models/user_model.dart';
import 'package:stamina_quiz/features/quiz/cubit/quiz_state.dart';
import 'package:stamina_quiz/features/quiz/data/easy_question.dart';
import 'package:stamina_quiz/features/quiz/data/hard_question.dart';
import 'package:stamina_quiz/features/quiz/data/legend_question.dart';
import 'package:stamina_quiz/features/quiz/data/medium_question.dart';
import 'package:stamina_quiz/features/quiz/model/question.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:stamina_quiz/features/stats/shared_preferences/stats_shared_preferences.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(QuizInitial());
  late Question currentQuestion;
  late bool customerAnswer = false;
  bool isEnable = true;
  bool isChosen = false;
  bool isShowDiscount = false;
  bool isShowGoodLuckNextTime = false;
  int currentDifficulty = 1;

  void getQuestion(int difficulty) {
    currentDifficulty = difficulty;
    if (difficulty == 1) {
      Random r = Random();
      int random = r.nextInt(easyQuestions.length);
      currentQuestion = easyQuestions[random];
    } else if (difficulty == 2) {
      Random r = Random();
      int random = r.nextInt(mediumQuestions.length);
      currentQuestion = mediumQuestions[random];
    } else if (difficulty == 3) {
      Random r = Random();
      int random = r.nextInt(hardQuestions.length);
      currentQuestion = hardQuestions[random];
    } else {
      Random r = Random();
      int random = r.nextInt(legendQuestions.length);
      currentQuestion = legendQuestions[random];
    }
  }

  void checkAnswer(bool answer) {
    isChosen = true;
    isEnable = false;
    UserModel().answer = answer;
    if (answer) {
      isShowDiscount = true;
      emit(CorrectAnswerState());
    } else {
      isShowGoodLuckNextTime = true;
      emit(WrongAnswerState());
    }
    // switch (currentDifficulty) {
    //   case 1:
    //     StatsSharedPreferences().addEasy(answer);
    //   case 2:
    //     StatsSharedPreferences().addMedium(answer);
    //   case 3:
    //     StatsSharedPreferences().addHard(answer);
    //   case 4:
    //     StatsSharedPreferences().addLegend(answer);
    // }
    addToFirestore();
  }

  Future<void> addToFirestore() async {
    await FirebaseFirestore.instance.collection('quiz').add({
      'name': UserModel().name,
      'phone': UserModel().phone,
      'email': UserModel().email,
      'discount': UserModel().discount,
      'answer': UserModel().answer,
      'location': UserModel().location,
    });
    UserModel().reset();
  }
}
