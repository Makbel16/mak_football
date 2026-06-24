import 'package:shared_preferences/shared_preferences.dart';

class SaveService {
  Future<void> setActiveSlot(int slot) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('active_save_slot', slot);
  }

  Future<int> getActiveSlot() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('active_save_slot') ?? 1;
  }
}
