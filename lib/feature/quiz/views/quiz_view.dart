import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/core/models/user_model.dart';
import 'package:stamina_quiz/feature/quiz/cubit/quiz_cubit.dart';
import 'package:stamina_quiz/feature/quiz/cubit/quiz_state.dart';
import 'package:stamina_quiz/feature/quiz/views/widgets/answer_container.dart';

class QuizView extends StatelessWidget {
  QuizView({super.key, required this.difficulty, required this.discount});
  final int difficulty;
  final String discount;
  final ConfettiController _confettiController =
      ConfettiController(duration: const Duration(seconds: 3));
  final ConfettiController _wrongController =
      ConfettiController(duration: const Duration(seconds: 3));

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuizCubit()..getQuestion(difficulty),
      child: BlocConsumer<QuizCubit, QuizState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          if (state is CorrectAnswerState) {
            UserModel().answer = true;
            _confettiController.play();
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pop(context);
            });
          }
          if (state is WrongAnswerState) {
            _wrongController.play();
            UserModel().answer = false;
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pop(context);
            });
          }
          QuizCubit cubit = BlocProvider.of(context);
          return Scaffold(
            appBar: AppBar(),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Stack(
                children: [
                  //question/answer column
                  Column(
                    children: [
                      Text(
                        cubit.currentQuestion.question,
                        style: const TextStyle(
                          fontSize: 24,
                        ),
                      ),
                      Column(
                          children: cubit.currentQuestion.answers.map((e) {
                        return InkWell(
                            onTap: cubit.isEnable
                                ? () {
                                    cubit.checkAnswer(e.trueFalse);
                                  }
                                : null,
                            child: AnswersContainer(
                              isTrue: e.trueFalse,
                              isChoosen: cubit.isChoosen,
                              answer: e.answerText,
                            ));
                      }).toList())
                    ],
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: ConfettiWidget(
                      confettiController: _wrongController,
                      blastDirectionality: BlastDirectionality.explosive,
                      numberOfParticles:
                          30, // Increase number of confetti pieces (default is 10)
                      emissionFrequency:
                          0.05, // More frequent emissions (default is 0.02)
                      maxBlastForce: 10, // Higher speed/force (default is 20)
                      minBlastForce:
                          5, // Minimum force for variety (default is 5)
                      particleDrag:
                          0.1, // Less drag for faster movement (default is 0.1)
                      minimumSize: const Size(10, 10), // Larger minimum size
                      maximumSize: const Size(20, 20),
                      shouldLoop: false,
                      colors: const [
                        Colors.red,
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: ConfettiWidget(
                      confettiController: _confettiController,
                      blastDirectionality: BlastDirectionality.explosive,
                      numberOfParticles:
                          200, // Increase number of confetti pieces (default is 10)
                      emissionFrequency:
                          0.01, // More frequent emissions (default is 0.02)
                      maxBlastForce: 100, // Higher speed/force (default is 20)
                      minBlastForce:
                          20, // Minimum force for variety (default is 5)
                      particleDrag:
                          0.05, // Less drag for faster movement (default is 0.1)
                      minimumSize: const Size(10, 10), // Larger minimum size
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
                                color: Colors.white
                                    .withOpacity(0.3), // Semi-transparent white
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white
                                      .withOpacity(0.5), // Subtle border
                                  width: 1.5,
                                )),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'You Win',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  '$discount% ',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 64,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Text(
                                  'discount',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ))),
                  Visibility(
                      visible: cubit.isShowGoodLuckNextTime,
                      child: Align(
                          alignment: Alignment.center,
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                                color: Colors.white
                                    .withOpacity(0.3), // Semi-transparent white
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white
                                      .withOpacity(0.5), // Subtle border
                                  width: 1.5,
                                )),
                            child: const Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Sorry :(',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Good luck next time ',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          )))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
