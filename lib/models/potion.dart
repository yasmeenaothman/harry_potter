import 'package:equatable/equatable.dart';

class Potion extends Equatable {
  final String id;
  final String name;
  final String effect;
  final String sideEffects;
  final String characteristics;
  final String time;
  final String difficulty;
  final String ingredients;
  final String inventors;
  final String manufacturers;
  final String image;
  final String wiki;
  final bool isFavorite;

  const Potion({
    required this.id,
    required this.name,
    required this.effect,
    required this.sideEffects,
    required this.characteristics,
    required this.time,
    required this.difficulty,
    required this.ingredients,
    required this.inventors,
    required this.manufacturers,
    required this.image,
    required this.wiki,
    this.isFavorite = false,
  });

  factory Potion.fromJson(Map<String, dynamic> json) {
    return Potion(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      effect: json['effect'] ?? '',
      sideEffects: json['sideEffects'] ?? '',
      characteristics: json['characteristics'] ?? '',
      time: json['time'] ?? '',
      difficulty: json['difficulty'] ?? '',
      ingredients: json['ingredients'] ?? '',
      inventors: json['inventors'] ?? '',
      manufacturers: json['manufacturers'] ?? '',
      image: json['image'] ?? '',
      wiki: json['wiki'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'effect': effect,
      'sideEffects': sideEffects,
      'characteristics': characteristics,
      'time': time,
      'difficulty': difficulty,
      'ingredients': ingredients,
      'inventors': inventors,
      'manufacturers': manufacturers,
      'image': image,
      'wiki': wiki,
      'isFavorite': isFavorite,
    };
  }

  Potion copyWith({
    String? id,
    String? name,
    String? effect,
    String? sideEffects,
    String? characteristics,
    String? time,
    String? difficulty,
    String? ingredients,
    String? inventors,
    String? manufacturers,
    String? image,
    String? wiki,
    bool? isFavorite,
  }) {
    return Potion(
      id: id ?? this.id,
      name: name ?? this.name,
      effect: effect ?? this.effect,
      sideEffects: sideEffects ?? this.sideEffects,
      characteristics: characteristics ?? this.characteristics,
      time: time ?? this.time,
      difficulty: difficulty ?? this.difficulty,
      ingredients: ingredients ?? this.ingredients,
      inventors: inventors ?? this.inventors,
      manufacturers: manufacturers ?? this.manufacturers,
      image: image ?? this.image,
      wiki: wiki ?? this.wiki,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    effect,
    sideEffects,
    characteristics,
    time,
    difficulty,
    ingredients,
    inventors,
    manufacturers,
    image,
    wiki,
    isFavorite,
  ];
}
