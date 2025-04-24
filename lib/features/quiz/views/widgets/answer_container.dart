import 'package:flutter/material.dart';

class AnswersContainer extends StatelessWidget {
  const AnswersContainer(
      {super.key,
      this.isChosen = false,
      required this.isTrue,
      required this.answer});
  final bool isChosen;
  final bool isTrue;
  final String answer;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).colorScheme.primaryContainer,
            border: Border.all(
                width: 2,
                color: isChosen && isTrue
                    ? Colors.green
                    : !isChosen
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Colors.red)),
        child: Center(
            child: Text(
          answer,
          style: const TextStyle(fontSize: 18),
        )),
      ),
    );
  }
}
