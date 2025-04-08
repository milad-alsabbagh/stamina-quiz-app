import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/core/widgets/game_score.dart';
import 'package:stamina_quiz/feature/home/views/home_view.dart';
import 'package:stamina_quiz/feature/spinning_wheel/cubit/spinning_wheel_cubit.dart';
import 'package:stamina_quiz/feature/spinning_wheel/cubit/spinning_wheel_state.dart';
import 'package:stamina_quiz/feature/spinning_wheel/views/widgets/spinning_wheel.dart';
import 'package:widget_spinning_wheel/widget_spinning_wheel.dart';

class SpinningWheelView extends StatelessWidget {
  SpinningWheelView({super.key});
  final ConfettiController _discountController =
      ConfettiController(duration: const Duration(seconds: 3));
  final ConfettiController _wrongController =
      ConfettiController(duration: const Duration(seconds: 3));

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SpinningWheelCubit(),
      child: BlocConsumer<SpinningWheelCubit, SpinningWheelState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          SpinningWheelCubit cubit = BlocProvider.of(context);
          if (state is GoodLuckNextTimeState) {
            _wrongController.play();
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) {
                return const HomeView();
              }));
            });
          }
          if (state is DiscountState) {
            _discountController.play();
            Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) {
                return const HomeView();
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
                        colours: [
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
                      confettiController: _discountController,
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
