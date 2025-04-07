import 'package:flutter/material.dart';
import 'package:stamina_quiz/core/models/user_model.dart';
import 'package:stamina_quiz/core/widgets/level_container.dart';
import 'package:stamina_quiz/feature/quiz/views/quiz_view.dart';

class QuizLevelsView extends StatelessWidget {
  const QuizLevelsView({super.key});
  static List<LevelContainer> levels = [
    LevelContainer(
      difficulty: 'Easy',
      color: Colors.green[400],
      discount: '5',
      difficultyNumber: 1,
    ),
    LevelContainer(
        difficulty: 'Medium',
        color: Colors.yellow[700],
        discount: '10',
        difficultyNumber: 2),
    LevelContainer(
        difficulty: 'Hard',
        difficultyNumber: 3,
        color: Colors.orange[600],
        discount: '15'),
    LevelContainer(
        difficulty: 'Legend',
        difficultyNumber: 4,
        color: Colors.red[700],
        discount: '20')
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      // drawer: Drawer(
      //   child: ListView(
      //     padding: EdgeInsets.zero,
      //     children: [
      //       DrawerHeader(
      //         decoration: const BoxDecoration(
      //           color: Colors.blueGrey,
      //         ),
      //         child: Column(
      //           crossAxisAlignment: CrossAxisAlignment.center,
      //           children: [
      //             CircleAvatar(
      //               radius: 30,
      //               backgroundColor: Colors.black,
      //               child: Image.asset('assets/images/logo.png'),
      //             ),
      //             const SizedBox(height: 10),
      //             const Text(
      //               'Stamina Nutrition',
      //               style: TextStyle(
      //                 color: Colors.white,
      //                 fontSize: 20,
      //               ),
      //             ),
      //             const Text(
      //               'stamina-nutrition.com',
      //               style: TextStyle(
      //                 color: Colors.white70,
      //                 fontSize: 14,
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //       ListTile(
      //         leading: const Icon(Icons.trending_up),
      //         title: const Text('Stats'),
      //         onTap: () {
      //           Navigator.push(context, MaterialPageRoute(builder: (context) {
      //             return StatsView();
      //           }));
      //         },
      //       ),
      //       ListTile(
      //         leading: const Icon(Icons.settings),
      //         title: const Text('Settings'),
      //         onTap: () {
      //           Navigator.pop(context);
      //           // Navigate to settings
      //         },
      //       ),
      //     ],
      //   ),
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                  height: MediaQuery.of(context).size.height / 3,
                  child: Image.asset(
                    'assets/images/logo.png',
                  )),
              Column(
                  children: levels
                      .map(
                        (e) => InkWell(
                          onTap: () {
                            UserModel().discount = e.discount;
                            print(UserModel().toString());
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => QuizView(
                                        discount: e.discount,
                                        difficulty: e.difficultyNumber)));
                          },
                          child: LevelContainer(
                            difficulty: e.difficulty,
                            color: e.color,
                            discount: e.discount,
                            difficultyNumber: e.difficultyNumber,
                          ),
                        ),
                      )
                      .toList()),
              const Text('Powered By Stamina Nutrition team')
            ],
          ),
        ),
      ),
    );
  }
}
