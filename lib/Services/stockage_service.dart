import 'package:shared_preferences/shared_preferences.dart';

class StockageService {
  static const String _cle = 'liste_taches';

  Future<List<String>> chargerTaches() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_cle) ?? [];
  }

  Future<void> souvegarderTaches(
    List<String> taches,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_cle, taches);
  }
}
