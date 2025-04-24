import 'package:flutter/material.dart';

class LevelContainer extends StatelessWidget {
  const LevelContainer(
      {super.key,
      required this.difficulty,
      required this.color,
      required this.difficultyNumber,
      required this.discount});
  final String difficulty;
  final Color? color;
  final String discount;
  final int difficultyNumber;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        width: double.infinity,
        height: 70,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(8.0)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              difficulty,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              width: 10,
            ),
            //logo and discount percentage
            Text(
              '$discount% discount',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w400),
            )
          ],
        ),
      ),
    );
  }
}
