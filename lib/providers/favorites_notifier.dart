import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesNotifier extends StateNotifier<Set<String>> {
  FavoritesNotifier() : super(<String>{}) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getStringList('favorites')?.toSet() ?? <String>{};
  }

  Future<void> toggle(String productId) async {
    final updated = {...state};
    updated.contains(productId)
        ? updated.remove(productId)
        : updated.add(productId);
    state = updated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', state.toList());
  }
}
