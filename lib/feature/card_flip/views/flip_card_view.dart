import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/feature/card_flip/cubit/flip_card_cubit.dart';
import 'package:stamina_quiz/feature/card_flip/cubit/flip_card_state.dart';
import 'package:stamina_quiz/feature/card_flip/views/widgets/flip_card.dart';

class CardFlipView extends StatelessWidget {
  const CardFlipView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FlipCardCubit()..shuffleCards(),
      child: BlocConsumer<FlipCardCubit, FlipCardState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          FlipCardCubit cubit = BlocProvider.of(context);
          return Scaffold(
            appBar: AppBar(),
            body: Column(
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
          );
        },
      ),
    );
  }
}
