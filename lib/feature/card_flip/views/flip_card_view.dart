import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/core/widgets/game_score.dart';
import 'package:stamina_quiz/feature/card_flip/cubit/flip_card_cubit.dart';
import 'package:stamina_quiz/feature/card_flip/cubit/flip_card_state.dart';
import 'package:stamina_quiz/feature/card_flip/views/widgets/flip_card.dart';
import 'package:stamina_quiz/feature/home/views/home_view.dart';

class FlipCardView extends StatelessWidget {
  FlipCardView({super.key});
  final ConfettiController _confettiController =
      ConfettiController(duration: const Duration(seconds: 3));
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FlipCardCubit()
        ..shuffleCards()
        ..startTheGame(),
      child: BlocConsumer<FlipCardCubit, FlipCardState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          FlipCardCubit cubit = BlocProvider.of(context);
          if (state is FlipCardDiscountState ||
              state is FlipCardGoodLuckNextTimeState) {
            _confettiController.play();
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => const HomeView()));
            });
          }
          return Scaffold(
            appBar: AppBar(),
            body: Stack(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          const Text(
                            'Your score is:',
                            style: TextStyle(fontSize: 24, color: Colors.white),
                          ),
                          Text(
                            '${cubit.score.toString()}%',
                            style: const TextStyle(
                                fontSize: 24,
                                color: Colors.green,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: (4 * 140) + (3 * 8),
                              height: ((cubit.cards.length / 4).ceil() * 200) +
                                  (((cubit.cards.length / 4).ceil() - 1) * 8),
                              child: GridView.builder(
                                itemCount: cubit.cards.length,
                                gridDelegate:
                                    const SliverGridDelegateWithMaxCrossAxisExtent(
                                  childAspectRatio: 140 / 200,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  mainAxisExtent: 200,
                                  maxCrossAxisExtent: 140,
                                ),
                                itemBuilder: (context, index) {
                                  return FlipCardWidget(
                                    isInPlay: cubit.isInPlay,
                                    imagePath: cubit.cards[index].imagePath,
                                    id: cubit.cards[index].id,
                                    isFlipped: cubit.cards[index].isFlipped,
                                    onFlip: (id) {
                                      cubit.check(id, index);
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                Align(
                  alignment: state is FlipCardDiscountState
                      ? Alignment.center
                      : Alignment.topCenter,
                  child: ConfettiWidget(
                    confettiController: _confettiController,
                    blastDirectionality: BlastDirectionality.explosive,
                    numberOfParticles:
                        state is FlipCardDiscountState ? 200 : 30,
                    emissionFrequency: 0.05,
                    maxBlastForce: state is FlipCardDiscountState ? 100 : 10,
                    minBlastForce: state is FlipCardDiscountState ? 20 : 5,
                    particleDrag: state is FlipCardDiscountState ? 0.05 : 0.1,
                    minimumSize: const Size(10, 10),
                    maximumSize: const Size(20, 20),
                    shouldLoop: false,
                    colors: state is FlipCardDiscountState
                        ? [
                            Colors.green,
                            Colors.blue,
                            Colors.red,
                            Colors.yellow,
                            Colors.white,
                          ]
                        : [Colors.red],
                  ),
                ),
                Visibility(
                    visible: state is FlipCardDiscountState,
                    child: Align(
                        alignment: Alignment.center,
                        child: GameScore(
                          headLine: 'You win',
                          discountValue: cubit.score.toString(),
                          summary: 'Discount',
                        ))),
                Visibility(
                    visible: state is FlipCardGoodLuckNextTimeState,
                    child: const Align(
                        alignment: Alignment.center,
                        child: GameScore(
                          headLine: 'Good Luck next time',
                          summary: ':(',
                        ))),
              ],
            ),
          );
        },
      ),
    );
  }
}
