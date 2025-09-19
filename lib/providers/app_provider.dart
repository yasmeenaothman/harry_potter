import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../models/character.dart';
import '../models/spell.dart';
import '../models/house.dart';
import '../models/potion.dart';

// API Service Provider
final apiServiceProvider = Provider<ApiService>((ref) {
  final apiService = ApiService();
  apiService.initialize();
  return apiService;
});

// Storage Service Provider
final storageServiceProvider = Provider<StorageService>((ref) {
  final storageService = StorageService();
  storageService.initialize();
  return storageService;
});

// Characters Provider
final charactersProvider =
    StateNotifierProvider<CharactersNotifier, AsyncValue<List<Character>>>((
      ref,
    ) {
      final apiService = ref.watch(apiServiceProvider);
      final storageService = ref.watch(storageServiceProvider);
      return CharactersNotifier(apiService, storageService);
    });

class CharactersNotifier extends StateNotifier<AsyncValue<List<Character>>> {
  final ApiService _apiService;
  final StorageService _storageService;

  CharactersNotifier(this._apiService, this._storageService)
    : super(const AsyncValue.loading()) {
    loadCharacters();
  }

  Future<void> loadCharacters() async {
    try {
      state = const AsyncValue.loading();

      // Try to load from cache first
      final cachedCharacters = _storageService.getCachedCharacters();

      if (cachedCharacters.isNotEmpty && !_storageService.isDataStale()) {
        state = AsyncValue.data(cachedCharacters);
      } else {
        // Load from API
        final characters = await _apiService.getCharacters();
        await _storageService.cacheCharacters(characters);
        state = AsyncValue.data(characters);
      }
    } catch (error, stackTrace) {
      // Try to load from cache as fallback
      final cachedCharacters = _storageService.getCachedCharacters();
      if (cachedCharacters.isNotEmpty) {
        state = AsyncValue.data(cachedCharacters);
      } else {
        state = AsyncValue.error(error, stackTrace);
      }
    }
  }

  Future<void> refreshCharacters() async {
    try {
      final characters = await _apiService.getCharacters();
      await _storageService.cacheCharacters(characters);
      state = AsyncValue.data(characters);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleFavorite(String characterId) async {
    final currentState = state;
    if (currentState.hasValue) {
      final characters = currentState.value!;
      final characterIndex = characters.indexWhere((c) => c.id == characterId);

      if (characterIndex != -1) {
        final character = characters[characterIndex];
        final updatedCharacter = character.copyWith(
          isFavorite: !character.isFavorite,
        );

        await _storageService.updateCharacterFavorite(
          characterId,
          updatedCharacter.isFavorite,
        );

        final updatedCharacters = List<Character>.from(characters);
        updatedCharacters[characterIndex] = updatedCharacter;

        state = AsyncValue.data(updatedCharacters);
      }
    }
  }

  List<Character> getFavoriteCharacters() {
    return _storageService.getFavoriteCharacters();
  }

  List<Character> searchCharacters(String query) {
    return _storageService.searchCharacters(query);
  }

  Future<List<Character>> getCharactersByHouse(String house) async {
    try {
      return await _apiService.getCharactersByHouse(house);
    } catch (e) {
      // Fallback to cached data
      return _storageService
          .getCachedCharacters()
          .where((c) => c.house.toLowerCase() == house.toLowerCase())
          .toList();
    }
  }
}

// Spells Provider
final spellsProvider =
    StateNotifierProvider<SpellsNotifier, AsyncValue<List<Spell>>>((ref) {
      final apiService = ref.watch(apiServiceProvider);
      final storageService = ref.watch(storageServiceProvider);
      return SpellsNotifier(apiService, storageService);
    });

class SpellsNotifier extends StateNotifier<AsyncValue<List<Spell>>> {
  final ApiService _apiService;
  final StorageService _storageService;

  SpellsNotifier(this._apiService, this._storageService)
    : super(const AsyncValue.loading()) {
    loadSpells();
  }

  Future<void> loadSpells() async {
    try {
      state = const AsyncValue.loading();

      final cachedSpells = _storageService.getCachedSpells();

      if (cachedSpells.isNotEmpty && !_storageService.isDataStale()) {
        state = AsyncValue.data(cachedSpells);
      } else {
        final spells = await _apiService.getSpells();
        await _storageService.cacheSpells(spells);
        state = AsyncValue.data(spells);
      }
    } catch (error, stackTrace) {
      final cachedSpells = _storageService.getCachedSpells();
      if (cachedSpells.isNotEmpty) {
        state = AsyncValue.data(cachedSpells);
      } else {
        state = AsyncValue.error(error, stackTrace);
      }
    }
  }

  Future<void> refreshSpells() async {
    try {
      final spells = await _apiService.getSpells();
      await _storageService.cacheSpells(spells);
      state = AsyncValue.data(spells);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleFavorite(String spellId) async {
    final currentState = state;
    if (currentState.hasValue) {
      final spells = currentState.value!;
      final spellIndex = spells.indexWhere((s) => s.id == spellId);

      if (spellIndex != -1) {
        final spell = spells[spellIndex];
        final updatedSpell = spell.copyWith(isFavorite: !spell.isFavorite);

        await _storageService.updateSpellFavorite(
          spellId,
          updatedSpell.isFavorite,
        );

        final updatedSpells = List<Spell>.from(spells);
        updatedSpells[spellIndex] = updatedSpell;

        state = AsyncValue.data(updatedSpells);
      }
    }
  }

  List<Spell> getFavoriteSpells() {
    return _storageService.getFavoriteSpells();
  }

  List<Spell> searchSpells(String query) {
    return _storageService.searchSpells(query);
  }
}

// Houses Provider
final housesProvider =
    StateNotifierProvider<HousesNotifier, AsyncValue<List<House>>>((ref) {
      final apiService = ref.watch(apiServiceProvider);
      final storageService = ref.watch(storageServiceProvider);
      return HousesNotifier(apiService, storageService);
    });

class HousesNotifier extends StateNotifier<AsyncValue<List<House>>> {
  final ApiService _apiService;
  final StorageService _storageService;

  HousesNotifier(this._apiService, this._storageService)
    : super(const AsyncValue.loading()) {
    loadHouses();
  }

  Future<void> loadHouses() async {
    try {
      state = const AsyncValue.loading();

      final cachedHouses = _storageService.getCachedHouses();

      if (cachedHouses.isNotEmpty && !_storageService.isDataStale()) {
        state = AsyncValue.data(cachedHouses);
      } else {
        final houses = await _apiService.getHouses();
        await _storageService.cacheHouses(houses);
        state = AsyncValue.data(houses);
      }
    } catch (error, stackTrace) {
      final cachedHouses = _storageService.getCachedHouses();
      if (cachedHouses.isNotEmpty) {
        state = AsyncValue.data(cachedHouses);
      } else {
        state = AsyncValue.error(error, stackTrace);
      }
    }
  }

  Future<void> refreshHouses() async {
    try {
      final houses = await _apiService.getHouses();
      await _storageService.cacheHouses(houses);
      state = AsyncValue.data(houses);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

// Potions Provider
final potionsProvider =
    StateNotifierProvider<PotionsNotifier, AsyncValue<List<Potion>>>((ref) {
      final apiService = ref.watch(apiServiceProvider);
      final storageService = ref.watch(storageServiceProvider);
      return PotionsNotifier(apiService, storageService);
    });

class PotionsNotifier extends StateNotifier<AsyncValue<List<Potion>>> {
  final ApiService _apiService;
  final StorageService _storageService;

  PotionsNotifier(this._apiService, this._storageService)
    : super(const AsyncValue.loading()) {
    loadPotions();
  }

  Future<void> loadPotions() async {
    try {
      state = const AsyncValue.loading();

      final cachedPotions = _storageService.getCachedPotions();

      if (cachedPotions.isNotEmpty && !_storageService.isDataStale()) {
        state = AsyncValue.data(cachedPotions);
      } else {
        final potions = await _apiService.getPotions();
        await _storageService.cachePotions(potions);
        state = AsyncValue.data(potions);
      }
    } catch (error, stackTrace) {
      final cachedPotions = _storageService.getCachedPotions();
      if (cachedPotions.isNotEmpty) {
        state = AsyncValue.data(cachedPotions);
      } else {
        state = AsyncValue.error(error, stackTrace);
      }
    }
  }

  Future<void> refreshPotions() async {
    try {
      final potions = await _apiService.getPotions();
      await _storageService.cachePotions(potions);
      state = AsyncValue.data(potions);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleFavorite(String potionId) async {
    final currentState = state;
    if (currentState.hasValue) {
      final potions = currentState.value!;
      final potionIndex = potions.indexWhere((p) => p.id == potionId);

      if (potionIndex != -1) {
        final potion = potions[potionIndex];
        final updatedPotion = potion.copyWith(isFavorite: !potion.isFavorite);

        await _storageService.updatePotionFavorite(
          potionId,
          updatedPotion.isFavorite,
        );

        final updatedPotions = List<Potion>.from(potions);
        updatedPotions[potionIndex] = updatedPotion;

        state = AsyncValue.data(updatedPotions);
      }
    }
  }

  List<Potion> getFavoritePotions() {
    return _storageService.getFavoritePotions();
  }

  List<Potion> searchPotions(String query) {
    return _storageService.searchPotions(query);
  }
}

// Theme Provider
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((
  ref,
) {
  final storageService = ref.watch(storageServiceProvider);
  return ThemeModeNotifier(storageService);
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final StorageService _storageService;

  ThemeModeNotifier(this._storageService) : super(ThemeMode.system) {
    _loadThemeMode();
  }

  void _loadThemeMode() {
    final themeModeString = _storageService.getThemeMode();
    switch (themeModeString) {
      case 'light':
        state = ThemeMode.light;
        break;
      case 'dark':
        state = ThemeMode.dark;
        break;
      default:
        state = ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    state = themeMode;
    String themeModeString;
    switch (themeMode) {
      case ThemeMode.light:
        themeModeString = 'light';
        break;
      case ThemeMode.dark:
        themeModeString = 'dark';
        break;
      case ThemeMode.system:
        themeModeString = 'system';
        break;
    }
    await _storageService.setThemeMode(themeModeString);
  }
}
