import 'package:flutter/material.dart';

class StatContainer extends StatelessWidget {
  const StatContainer(
      {super.key,
      required this.difficulty,
      this.allAnswers = 0,
      this.correctAnswers = 0,
      this.wrongAnswers = 0});
  final String difficulty;
  final int allAnswers;
  final int wrongAnswers;
  final int correctAnswers;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
            color: Colors.blueGrey, borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            Text(
              difficulty,
              style: const TextStyle(color: Colors.white, fontSize: 24),
            ),
            Container(
              width: double.infinity,
              height: 2,
              color: Colors.grey,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'All',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Text(
                        allAnswers.toString(),
                        style:
                            const TextStyle(color: Colors.black, fontSize: 20),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'Right',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Text(
                        correctAnswers.toString(),
                        style:
                            const TextStyle(color: Colors.green, fontSize: 20),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'Wrong',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Text(
                        wrongAnswers.toString(),
                        style: const TextStyle(
                            color: Colors.redAccent, fontSize: 20),
                      )
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
