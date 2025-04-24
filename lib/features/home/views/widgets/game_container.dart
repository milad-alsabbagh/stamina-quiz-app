import 'package:flutter/material.dart';

class GameContainer extends StatelessWidget {
  const GameContainer({
    super.key,
    this.discount = '15%',
    this.gameName = 'Stamina Quiz',
    this.gameDesc = 'Test your knowledge and WIN',
    this.imagePath = 'assets/images/logo.png',
  });
  final String discount;
  final String gameName;
  final String gameDesc;
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: Colors.black26, borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          //game name desc and discount column
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gameName,
                  style: const TextStyle(
                      fontSize: 32, fontWeight: FontWeight.w500),
                ),
                Text(
                  gameDesc,
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          discount,
                          style: const TextStyle(
                              fontSize: 36,
                              color: Colors.green,
                              fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          'discount',
                          style: TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          //space sized box
          const Expanded(
            flex: 1,
            child: SizedBox(),
          ),
          Expanded(
            flex: 1,
            child: SizedBox(height: 200, child: Image.asset(imagePath)),
          ),
          //game image 1/3  of width
        ],
      ),
    );
  }
}
