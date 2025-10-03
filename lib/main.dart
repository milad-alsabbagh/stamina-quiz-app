import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:stamina_quiz/core/mi_theme/themes.dart';

import 'package:stamina_quiz/features/stats/shared_preferences/stats_shared_preferences.dart';
import 'package:stamina_quiz/features/video_view/video_view.dart';
import 'package:stamina_quiz/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StatsSharedPreferences().init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const StaminaQuiz());
}

class StaminaQuiz extends StatelessWidget {
  const StaminaQuiz({super.key});

// This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stamina quiz',
      theme: CustomThemeMode.dark,
      home: const VideoView(),
    );
  }
}
// TODO go to videoView after finish game
