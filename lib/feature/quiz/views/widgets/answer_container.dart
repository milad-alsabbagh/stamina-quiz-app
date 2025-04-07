import 'package:flutter/material.dart';

class AnswersContainer extends StatelessWidget {
  const AnswersContainer(
      {super.key,
      this.isChoosen = false,
      required this.isTrue,
      required this.answer});
  final bool isChoosen;
  final bool isTrue;
  final String answer;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12),
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).colorScheme.primaryContainer,
            border: Border.all(
                width: 2,
                color: isChoosen && isTrue
                    ? Colors.green
                    : !isChoosen
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Colors.red)),
        child: Center(
            child: Text(
          answer,
          style: TextStyle(fontSize: 18),
        )),
      ),
    );
  }
}
