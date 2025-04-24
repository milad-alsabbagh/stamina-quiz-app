// ignore_for_file: use_build_context_synchronously

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/core/models/user_model.dart';
import 'package:stamina_quiz/features/home/views/home_view.dart';
import 'package:stamina_quiz/features/quiz/cubit/quiz_cubit.dart';
import 'package:stamina_quiz/features/quiz/cubit/quiz_state.dart';
import 'package:stamina_quiz/features/quiz/views/widgets/answer_container.dart';

class QuizView extends StatefulWidget {
  const QuizView({super.key, required this.difficulty, required this.discount});
  final int difficulty;
  final String discount;

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  late final ConfettiController _correctAnswerConfettiController;
  late final ConfettiController _wrongAnswerConfettiController;

  @override
  void initState() {
    super.initState();
    _correctAnswerConfettiController =
        ConfettiController(duration: const Duration(seconds: 3));
    _wrongAnswerConfettiController =
        ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _correctAnswerConfettiController.stop();
    _correctAnswerConfettiController.dispose();
    _wrongAnswerConfettiController.stop();
    _wrongAnswerConfettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuizCubit()..getQuestion(widget.difficulty),
      child: BlocConsumer<QuizCubit, QuizState>(
        listener: (context, state) {
          if (state is CorrectAnswerState) {
            _correctAnswerConfettiController.play();
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomeView()),
                (route) => false,
              );
            });
          }
          if (state is WrongAnswerState) {
            _wrongAnswerConfettiController.play();
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomeView()),
                (route) => false,
              );
            });
          }
        },
        builder: (context, state) {
          QuizCubit cubit = BlocProvider.of(context);
          return Scaffold(
            appBar: AppBar(),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Stack(
                children: [
                  Column(
                    children: [
                      Text(
                        cubit.currentQuestion.question,
                        style: const TextStyle(fontSize: 24),
                      ),
                      Column(
                        children: cubit.currentQuestion.answers.map((e) {
                          return InkWell(
                            onTap: cubit.isEnable
                                ? () {
                                    print('Answer tapped: ${e.answerText}');
                                    cubit.checkAnswer(e.trueFalse);
                                  }
                                : null,
                            child: AnswersContainer(
                              isTrue: e.trueFalse,
                              isChosen: cubit.isChosen,
                              answer: e.answerText,
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: ConfettiWidget(
                      confettiController: _wrongAnswerConfettiController,
                      blastDirectionality: BlastDirectionality.explosive,
                      numberOfParticles: 80,
                      emissionFrequency: 0.02,
                      maxBlastForce: 50,
                      minBlastForce: 25,
                      particleDrag: 0.1,
                      minimumSize: const Size(10, 10),
                      maximumSize: const Size(20, 20),
                      shouldLoop: false,
                      colors: const [
                        Colors.red,
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: ConfettiWidget(
                      confettiController: _correctAnswerConfettiController,
                      blastDirectionality: BlastDirectionality.explosive,
                      numberOfParticles: 150,
                      emissionFrequency: 0.04,
                      maxBlastForce: 200,
                      minBlastForce: 100,
                      particleDrag: 0.05,
                      minimumSize: const Size(10, 10),
                      maximumSize: const Size(20, 20),
                      shouldLoop: false,
                      colors: const [
                        Colors.green,
                        Colors.blue,
                        Colors.red,
                        Colors.yellow,
                        Colors.white,
                      ],
                    ),
                  ),
                  Visibility(
                    visible: cubit.isShowDiscount,
                    child: Align(
                      alignment: Alignment.center,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.5),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'You Win',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${widget.discount}% ',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 64,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'discount',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Visibility(
                    visible: cubit.isShowGoodLuckNextTime,
                    child: Align(
                      alignment: Alignment.center,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.5),
                            width: 1.5,
                          ),
                        ),
                        child: const Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Sorry :(',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Good luck next time ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
