import 'package:flutter/material.dart';
import 'package:stamina_quiz/core/games_enum.dart';
import 'package:stamina_quiz/features/card_flip/views/flip_card_view.dart';
import 'package:stamina_quiz/features/home/views/widgets/game_container.dart';
import 'package:stamina_quiz/features/user_info/views/user_info_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      SizedBox(
                          height: MediaQuery.of(context).size.height / 4,
                          child: Image.asset(
                            'assets/images/logo.png',
                          )),
                      const SizedBox(
                        width: 15,
                      ),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Have a fun, Have A discount.',
                            style: TextStyle(fontSize: 32),
                          ),
                          Text(
                            'Test your knowledge, your memory and your luck.',
                            style: TextStyle(fontSize: 32),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return UserInfoView(
                            game: GamesEnum.luckWheel,
                          );
                        }));
                      },
                      child: const GameContainer(
                        imagePath: 'assets/images/luck_wheel_logo.png',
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
                            return UserInfoView(
                              game: GamesEnum.flipCard,
                            );
                          }));
                        },
                        child: const GameContainer(
                          imagePath: 'assets/images/flip_card_logo.png',
                          gameName: 'Stamina memory cards',
                          gameDesc: 'You have strong memory right?',
                          discount: '27%',
                        )),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    child: GestureDetector(
                        onTap: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return UserInfoView(
                              game: GamesEnum.quiz,
                            );
                          }));
                        },
                        child: const GameContainer(
                          gameName: 'Stamina Quiz',
                          gameDesc: 'Test your knowledge and WIN',
                          discount: '20%',
                          imagePath: 'assets/images/quiz_logo.png',
                        )),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
