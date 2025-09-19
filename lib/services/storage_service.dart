import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../models/character.dart';
import '../models/spell.dart';
import '../models/house.dart';
import '../models/potion.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  late SharedPreferences _prefs;

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Character Storage
  Future<void> cacheCharacters(List<Character> characters) async {
    final charactersJson = characters.map((c) => c.toJson()).toList();
    await _prefs.setString('cached_characters', jsonEncode(charactersJson));
    await setLastSyncTime(DateTime.now());
  }

  List<Character> getCachedCharacters() {
    final charactersJson = _prefs.getString('cached_characters');
    if (charactersJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(charactersJson);
        return decoded.map((json) => Character.fromJson(json)).toList();
      } catch (e) {
        return [];
      }
    }
    return [];
  }

  Character? getCachedCharacter(String id) {
    final characters = getCachedCharacters();
    try {
      return characters.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> updateCharacterFavorite(String id, bool isFavorite) async {
    final characters = getCachedCharacters();
    final characterIndex = characters.indexWhere((c) => c.id == id);

    if (characterIndex != -1) {
      final character = characters[characterIndex];
      final updatedCharacter = character.copyWith(isFavorite: isFavorite);
      characters[characterIndex] = updatedCharacter;
      await cacheCharacters(characters);
    }
  }

  List<Character> getFavoriteCharacters() {
    final characters = getCachedCharacters();
    return characters.where((character) => character.isFavorite).toList();
  }

  // Spell Storage
  Future<void> cacheSpells(List<Spell> spells) async {
    final spellsJson = spells.map((s) => s.toJson()).toList();
    await _prefs.setString('cached_spells', jsonEncode(spellsJson));
  }

  List<Spell> getCachedSpells() {
    final spellsJson = _prefs.getString('cached_spells');
    if (spellsJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(spellsJson);
        return decoded.map((json) => Spell.fromJson(json)).toList();
      } catch (e) {
        return [];
      }
    }
    return [];
  }

  Spell? getCachedSpell(String id) {
    final spells = getCachedSpells();
    try {
      return spells.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> updateSpellFavorite(String id, bool isFavorite) async {
    final spells = getCachedSpells();
    final spellIndex = spells.indexWhere((s) => s.id == id);

    if (spellIndex != -1) {
      final spell = spells[spellIndex];
      final updatedSpell = spell.copyWith(isFavorite: isFavorite);
      spells[spellIndex] = updatedSpell;
      await cacheSpells(spells);
    }
  }

  List<Spell> getFavoriteSpells() {
    final spells = getCachedSpells();
    return spells.where((spell) => spell.isFavorite).toList();
  }

  // House Storage
  Future<void> cacheHouses(List<House> houses) async {
    final housesJson = houses.map((h) => h.toJson()).toList();
    await _prefs.setString('cached_houses', jsonEncode(housesJson));
  }

  List<House> getCachedHouses() {
    final housesJson = _prefs.getString('cached_houses');
    if (housesJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(housesJson);
        return decoded.map((json) => House.fromJson(json)).toList();
      } catch (e) {
        return [];
      }
    }
    return [];
  }

  House? getCachedHouse(String id) {
    final houses = getCachedHouses();
    try {
      return houses.firstWhere((h) => h.id == id);
    } catch (e) {
      return null;
    }
  }

  // Potion Storage
  Future<void> cachePotions(List<Potion> potions) async {
    final potionsJson = potions.map((p) => p.toJson()).toList();
    await _prefs.setString('cached_potions', jsonEncode(potionsJson));
  }

  List<Potion> getCachedPotions() {
    final potionsJson = _prefs.getString('cached_potions');
    if (potionsJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(potionsJson);
        return decoded.map((json) => Potion.fromJson(json)).toList();
      } catch (e) {
        return [];
      }
    }
    return [];
  }

  Potion? getCachedPotion(String id) {
    final potions = getCachedPotions();
    try {
      return potions.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> updatePotionFavorite(String id, bool isFavorite) async {
    final potions = getCachedPotions();
    final potionIndex = potions.indexWhere((p) => p.id == id);

    if (potionIndex != -1) {
      final potion = potions[potionIndex];
      final updatedPotion = potion.copyWith(isFavorite: isFavorite);
      potions[potionIndex] = updatedPotion;
      await cachePotions(potions);
    }
  }

  List<Potion> getFavoritePotions() {
    final potions = getCachedPotions();
    return potions.where((potion) => potion.isFavorite).toList();
  }

  // Theme Storage
  Future<void> setThemeMode(String themeMode) async {
    await _prefs.setString(AppConstants.themeKey, themeMode);
  }

  String getThemeMode() {
    return _prefs.getString(AppConstants.themeKey) ?? 'system';
  }

  // Last Sync Time
  Future<void> setLastSyncTime(DateTime dateTime) async {
    await _prefs.setString(
      AppConstants.lastSyncKey,
      dateTime.toIso8601String(),
    );
  }

  DateTime? getLastSyncTime() {
    final dateString = _prefs.getString(AppConstants.lastSyncKey);
    if (dateString != null) {
      return DateTime.tryParse(dateString);
    }
    return null;
  }

  // Check if data is stale (older than 1 hour)
  bool isDataStale() {
    final lastSync = getLastSyncTime();
    if (lastSync == null) return true;

    final now = DateTime.now();
    final difference = now.difference(lastSync);
    return difference.inHours >= 1;
  }

  // Clear all cached data
  Future<void> clearCache() async {
    await _prefs.remove('cached_characters');
    await _prefs.remove('cached_spells');
    await _prefs.remove('cached_houses');
    await _prefs.remove('cached_potions');
    await _prefs.remove(AppConstants.lastSyncKey);
  }

  // Search functionality
  List<Character> searchCharacters(String query) {
    final characters = getCachedCharacters();
    if (query.isEmpty) return characters;

    return characters.where((character) {
      return character.name.toLowerCase().contains(query.toLowerCase()) ||
          character.house.toLowerCase().contains(query.toLowerCase()) ||
          character.species.toLowerCase().contains(query.toLowerCase()) ||
          character.actor.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  List<Spell> searchSpells(String query) {
    final spells = getCachedSpells();
    if (query.isEmpty) return spells;

    return spells.where((spell) {
      return spell.name.toLowerCase().contains(query.toLowerCase()) ||
          spell.incantation.toLowerCase().contains(query.toLowerCase()) ||
          spell.effect.toLowerCase().contains(query.toLowerCase()) ||
          spell.type.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  List<Potion> searchPotions(String query) {
    final potions = getCachedPotions();
    if (query.isEmpty) return potions;

    return potions.where((potion) {
      return potion.name.toLowerCase().contains(query.toLowerCase()) ||
          potion.effect.toLowerCase().contains(query.toLowerCase()) ||
          potion.ingredients.toLowerCase().contains(query.toLowerCase()) ||
          potion.difficulty.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}
