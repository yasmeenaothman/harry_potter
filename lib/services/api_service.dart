import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/app_constants.dart';
import '../models/character.dart';
import '../models/spell.dart';
import '../models/house.dart';
import '../models/potion.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  late Dio _dio;

  void initialize() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors for logging in debug mode
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
          responseHeader: false,
        ),
      );
    }
  }

  // Characters API
  Future<List<Character>> getCharacters() async {
    try {
      final response = await _dio.get(AppConstants.charactersEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Character.fromJson(json)).toList();
      } else {
        throw ApiException(
          'Failed to fetch characters: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  Future<Character> getCharacterById(String id) async {
    try {
      final response = await _dio.get('${AppConstants.charactersEndpoint}/$id');

      if (response.statusCode == 200) {
        return Character.fromJson(response.data);
      } else {
        throw ApiException('Failed to fetch character: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  Future<List<Character>> getCharactersByHouse(String house) async {
    try {
      final response = await _dio.get(
        '${AppConstants.charactersEndpoint}/house/$house',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Character.fromJson(json)).toList();
      } else {
        throw ApiException(
          'Failed to fetch characters by house: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  // Spells API
  Future<List<Spell>> getSpells() async {
    try {
      final response = await _dio.get(AppConstants.spellsEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Spell.fromJson(json)).toList();
      } else {
        throw ApiException('Failed to fetch spells: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  Future<Spell> getSpellById(String id) async {
    try {
      final response = await _dio.get('${AppConstants.spellsEndpoint}/$id');

      if (response.statusCode == 200) {
        return Spell.fromJson(response.data);
      } else {
        throw ApiException('Failed to fetch spell: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  // Houses API
  Future<List<House>> getHouses() async {
    try {
      final response = await _dio.get(AppConstants.housesEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => House.fromJson(json)).toList();
      } else {
        throw ApiException('Failed to fetch houses: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  Future<House> getHouseById(String id) async {
    try {
      final response = await _dio.get('${AppConstants.housesEndpoint}/$id');

      if (response.statusCode == 200) {
        return House.fromJson(response.data);
      } else {
        throw ApiException('Failed to fetch house: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  // Potions API
  Future<List<Potion>> getPotions() async {
    try {
      final response = await _dio.get(AppConstants.potionsEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Potion.fromJson(json)).toList();
      } else {
        throw ApiException('Failed to fetch potions: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  Future<Potion> getPotionById(String id) async {
    try {
      final response = await _dio.get('${AppConstants.potionsEndpoint}/$id');

      if (response.statusCode == 200) {
        return Potion.fromJson(response.data);
      } else {
        throw ApiException('Failed to fetch potion: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  // Error handling
  ApiException _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(AppConstants.networkErrorMessage);
      case DioExceptionType.badResponse:
        return ApiException(
          '${AppConstants.serverErrorMessage} (${e.response?.statusCode})',
        );
      case DioExceptionType.cancel:
        return ApiException('Request was cancelled');
      case DioExceptionType.connectionError:
        return ApiException(AppConstants.networkErrorMessage);
      case DioExceptionType.badCertificate:
        return ApiException('Certificate error');
      case DioExceptionType.unknown:
        if (e.error is SocketException) {
          return ApiException(AppConstants.networkErrorMessage);
        }
        return ApiException(AppConstants.unknownErrorMessage);
    }
  }
}

class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  @override
  String toString() => 'ApiException: $message';
}
