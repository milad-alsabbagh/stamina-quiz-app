import 'package:flutter/material.dart';

class GameScore extends StatelessWidget {
  const GameScore(
      {super.key,
      required this.headLine,
      this.discountValue = '',
      this.summary = ''});
  final String discountValue;
  final String headLine;
  final String summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5), // Semi-transparent white
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.black.withOpacity(0.5), // Subtle border
            width: 1.5,
          )),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            headLine,
            style: const TextStyle(
                color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          ),
          discountValue != ''
              ? Text(
                  '$discountValue%',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.bold),
                )
              : const SizedBox(),
          Text(
            summary,
            style: const TextStyle(
                color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
