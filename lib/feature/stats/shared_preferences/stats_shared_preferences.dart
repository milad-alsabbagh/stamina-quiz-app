import 'package:shared_preferences/shared_preferences.dart';

class StatsSharedPreferences {
  static final StatsSharedPreferences _instance =
      StatsSharedPreferences._internal();

  SharedPreferences? _preferences;

  factory StatsSharedPreferences() {
    return _instance;
  }

  StatsSharedPreferences._internal();

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  List<Map<String, dynamic>> getStats() {
    List<Map<String, dynamic>> stats = [];
    int allEasy = _preferences!.getInt('allEasy') ?? 0;
    int wrongEasy = _preferences!.getInt('wrongEasy') ?? 0;
    int correctEasy = _preferences!.getInt('correctEasy') ?? 0;
    stats.add({
      'difficulty': 'easy',
      'all': allEasy,
      'wrong': wrongEasy,
      'correct': correctEasy
    });
    int allMedium = _preferences!.getInt('allMedium') ?? 0;
    int wrongMedium = _preferences!.getInt('wrongMedium') ?? 0;
    int correctMedium = _preferences!.getInt('correctMedium') ?? 0;
    stats.add({
      'difficulty': 'Medium',
      'all': allMedium,
      'wrong': wrongMedium,
      'correct': correctMedium
    });
    int allHard = _preferences!.getInt('allHard') ?? 0;
    int wrongHard = _preferences!.getInt('wrongHard') ?? 0;
    int correctHard = _preferences!.getInt('correctHard') ?? 0;
    stats.add({
      'difficulty': 'Hard',
      'all': allHard,
      'wrong': wrongHard,
      'correct': correctHard
    });
    int allLegend = _preferences!.getInt('allLegend') ?? 0;
    int wrongLegend = _preferences!.getInt('wrongLegend') ?? 0;
    int correctLegend = _preferences!.getInt('correctLegend') ?? 0;
    stats.add({
      'difficulty': 'Legend',
      'all': allLegend,
      'wrong': wrongLegend,
      'correct': correctLegend
    });
    print(stats);
    return stats;
  }

  void addEasy(bool answer) {
    int allEasy = _preferences!.getInt('allEasy') ?? 0;
    if (!answer) {
      int wrongEasy = _preferences!.getInt('wrongEasy') ?? 0;
      _preferences!.setInt('wrongEasy', wrongEasy + 1);
    } else {
      int correctEasy = _preferences!.getInt('correctEasy') ?? 0;
      _preferences!.setInt('correctEasy', correctEasy + 1);
    }
    _preferences!.setInt('allEasy', allEasy + 1);
  }

  void addMedium(bool answer) {
    int allMedium = _preferences!.getInt('allMedium') ?? 0;
    if (!answer) {
      int wrongMedium = _preferences!.getInt('wrongMedium') ?? 0;
      _preferences!.setInt('wrongMedium', wrongMedium + 1);
    } else {
      int correctMedium = _preferences!.getInt('correctMedium') ?? 0;
      _preferences!.setInt('correctMedium', correctMedium + 1);
    }
    _preferences!.setInt('allMedium', allMedium + 1);
  }

  void addHard(bool answer) {
    int allHard = _preferences!.getInt('allHard') ?? 0;
    if (!answer) {
      int wrongHard = _preferences!.getInt('wrongHard') ?? 0;
      _preferences!.setInt('wrongHard', wrongHard + 1);
    } else {
      int correctHard = _preferences!.getInt('correctHard') ?? 0;
      _preferences!.setInt('correctHard', correctHard + 1);
    }
    _preferences!.setInt('allHard', allHard + 1);
  }

  void addLegend(bool answer) {
    int allLegend = _preferences!.getInt('allLegend') ?? 0;
    if (!answer) {
      int wrongLegend = _preferences!.getInt('wrongLegend') ?? 0;
      _preferences!.setInt('wrongLegend', wrongLegend + 1);
    } else {
      int correctLegend = _preferences!.getInt('correctLegend') ?? 0;
      _preferences!.setInt('correctLegend', correctLegend + 1);
    }
    _preferences!.setInt('allLegend', allLegend + 1);
  }
}
