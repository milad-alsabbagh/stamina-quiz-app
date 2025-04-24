import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/features/stats/cubit/stats_state.dart';
import 'package:stamina_quiz/features/stats/shared_preferences/stats_shared_preferences.dart';

class StatsCubit extends Cubit<StatsState> {
  StatsCubit() : super(StatsInitial());
  List<Map<String, dynamic>> allStats = [];
  void getStats() {
    allStats = StatsSharedPreferences().getStats();
  }
}
