import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_flip_card/controllers/flip_card_controllers.dart';
import 'package:flutter_flip_card/flipcard/flip_card.dart';
import 'package:flutter_flip_card/modal/flip_side.dart';

class FlipCardWidget extends StatefulWidget {
  const FlipCardWidget({
    super.key,
    required this.imagePath,
    required this.id,
    required this.onFlip,
    required this.isInPlay,
    required this.isFlipped,
  });
  final bool isInPlay;
  final int id;
  final bool isFlipped;
  final ValueChanged<int> onFlip;
  final String imagePath;

  @override
  State<FlipCardWidget> createState() => _FlipCardWidgetState();
}

class _FlipCardWidgetState extends State<FlipCardWidget> {
  late final FlipCardController _controller;

  @override
  void initState() {
    super.initState();
    _controller = FlipCardController();
    Future.delayed(const Duration(milliseconds: 500), () {
      flipCard();
    });
    Future.delayed(const Duration(seconds: 8), () {
      flipCard();
    });
  }

  Future<dynamic> flipCard() async {
    print('flipping ');
    await _controller.flipcard();
  }
  // @override
  // void didUpdateWidget(FlipCardWidget oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   log('flipping from update widget');
  //   if (widget.isFlipped != oldWidget.isFlipped) {
  //     if (widget.isFlipped && _controller.state!.isFront) {
  //       _controller.flipcard(); // Sync to back
  //     } else if (!widget.isFlipped && !_controller.state!.isFront) {
  //       _controller.flipcard(); // Sync to front
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.isInPlay
          ? () async {
              print("Tapped card ${widget.id}, isFlipped: ${widget.isFlipped}");
              if (!widget.isFlipped) {
                log('Flipping to back');
                await _controller.flipcard(); // Flip to back
                log('Flipped to back, isFront=${_controller.state!.isFront}');
                widget.onFlip(widget.id); // Update Cubit
              } /* else {
          log('Flipping to front');
          await _controller.flipcard(); // Flip back to front (optional)
          log('Flipped to front, isFront=${_controller.state.isFront}');
          widget.onFlip(widget.id); // Optional: Notify Cubit to reset
        } */
            }
          : null,
      child: FlipCard(
        rotateSide: RotateSide.right,
        onTapFlipping: false,
        axis: FlipAxis.vertical,
        controller: _controller,
        frontWidget: Center(
          child: Container(
            height: 200,
            width: 140,
            color: Colors.black,
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
        backWidget: Container(
          height: 50,
          width: 140,
          child: Image.asset(
            widget.imagePath,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
