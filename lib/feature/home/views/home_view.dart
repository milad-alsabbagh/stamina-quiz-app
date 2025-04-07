import 'package:flutter/material.dart';
import 'package:stamina_quiz/feature/card_flip/views/flip_card_view.dart';
import 'package:stamina_quiz/feature/home/views/widgets/game_container.dart';
import 'package:stamina_quiz/feature/user_info/views/user_info_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height / 4,
                  child: Image.asset(
                    'assets/images/logo.png',
                  )),
              SizedBox(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                      return UserInfoView(
                        gameNumber: 1,
                      );
                    }));
                  },
                  child: const GameContainer(
                    imagePath: 'assets/images/luckwheel.png',
                    gameName: 'Stamina Luck Wheel',
                    gameDesc: 'Feel lucky today? try your luck Here',
                    discount: '20%',
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                child: GestureDetector(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return CardFlipView();
                      }));
                    },
                    child: const GameContainer(
                      gameName: 'Stamina Flip the card',
                      gameDesc: 'Test your knowledge and WIN',
                      discount: '20%',
                    )),
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                child: GestureDetector(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return UserInfoView(
                          gameNumber: 2,
                        );
                      }));
                    },
                    child: const GameContainer(
                      gameName: 'Stamina Quiz',
                      gameDesc: 'Test your knowledge and WIN',
                      discount: '20%',
                    )),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
