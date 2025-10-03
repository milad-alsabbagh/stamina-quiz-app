// ignore_for_file: use_build_context_synchronously

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/core/widgets/game_score.dart';
import 'package:stamina_quiz/features/home/views/home_view.dart';
import 'package:stamina_quiz/features/spinning_wheel/cubit/spinning_wheel_cubit.dart';
import 'package:stamina_quiz/features/spinning_wheel/cubit/spinning_wheel_state.dart';
import 'package:stamina_quiz/features/spinning_wheel/views/widgets/mi_custom_wheel.dart';
import 'package:stamina_quiz/features/video_view/video_view.dart';

class SpinningWheelView extends StatelessWidget {
  SpinningWheelView({super.key});
  final ConfettiController _discountConfettiController =
      ConfettiController(duration: const Duration(seconds: 3));
  final ConfettiController _noDiscountConfettiController =
      ConfettiController(duration: const Duration(seconds: 3));

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SpinningWheelCubit(),
      child: BlocConsumer<SpinningWheelCubit, SpinningWheelState>(
        listener: (context, state) {},
        builder: (context, state) {
          SpinningWheelCubit cubit = BlocProvider.of(context);
          if (state is GoodLuckNextTimeState) {
            _noDiscountConfettiController.play();
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const VideoView()),
                (route) => false,
              );
            });
          }
          if (state is DiscountState) {
            _discountConfettiController.play();
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) {
                return const VideoView();
              }));
            });
          }
          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: Stack(
                alignment: AlignmentDirectional.center,
                children: [
                  Stack(
                    alignment: AlignmentDirectional.center,
                    children: [
                      CustomSpinningWheel(
                        canSpin: cubit.canSpin,
                        labels: const [
                          '20% Off 🤑',
                          '5% off',
                          '13% Off',
                          '0% Off Sorry 😞',
                          '10% off',
                        ],
                        defaultSpeed: 0.3,
                        colors: [
                          Colors.green[400] ?? Colors.green,
                          Colors.yellow[700] ?? Colors.yellow,
                          Colors.red[700] ?? Colors.red,
                          Colors.white70,
                          Colors.orange[600] ?? Colors.orangeAccent,
                        ],
                        onSpinComplete: (String label) {
                          cubit.checkAnswer(label);
                        },
                        size: 500,
                        textStyle: const TextStyle(
                            color: Colors.black,
                            fontSize: 24,
                            fontWeight: FontWeight.w500),
                      ),
                      const Positioned(
                          top: -32,
                          child: Icon(
                            Icons.arrow_drop_down,
                            size: 70,
                            color: Colors.black,
                          )),
                    ],
                  ),
                  CircleAvatar(
                      radius: 50, child: Image.asset('assets/images/logo.png')),
                  Align(
                    alignment: Alignment.topCenter,
                    child: ConfettiWidget(
                      confettiController: _noDiscountConfettiController,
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
                      confettiController: _discountConfettiController,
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
                      visible: state is DiscountState,
                      child: Align(
                          alignment: Alignment.center,
                          child: GameScore(
                            headLine: 'You win',
                            discountValue: cubit.discount,
                            summary: 'Discount',
                          ))),
                  Visibility(
                      visible: state is GoodLuckNextTimeState,
                      child: const Align(
                          alignment: Alignment.center,
                          child: GameScore(
                            headLine: 'Sorry :(',
                            summary: 'Good luck next time',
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
