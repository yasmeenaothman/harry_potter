import 'package:equatable/equatable.dart';

class House extends Equatable {
  final String id;
  final String name;
  final String houseColours;
  final String founder;
  final String animal;
  final String element;
  final String ghost;
  final String commonRoom;
  final List<String> heads;
  final List<String> traits;
  final String? mascot;
  final String? housePoints;

  const House({
    required this.id,
    required this.name,
    required this.houseColours,
    required this.founder,
    required this.animal,
    required this.element,
    required this.ghost,
    required this.commonRoom,
    required this.heads,
    required this.traits,
    this.mascot,
    this.housePoints,
  });

  factory House.fromJson(Map<String, dynamic> json) {
    return House(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      houseColours: json['houseColours'] ?? '',
      founder: json['founder'] ?? '',
      animal: json['animal'] ?? '',
      element: json['element'] ?? '',
      ghost: json['ghost'] ?? '',
      commonRoom: json['commonRoom'] ?? '',
      heads: List<String>.from(json['heads'] ?? []),
      traits: List<String>.from(json['traits'] ?? []),
      mascot: json['mascot'],
      housePoints: json['housePoints']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'houseColours': houseColours,
      'founder': founder,
      'animal': animal,
      'element': element,
      'ghost': ghost,
      'commonRoom': commonRoom,
      'heads': heads,
      'traits': traits,
      'mascot': mascot,
      'housePoints': housePoints,
    };
  }

  // Helper methods for UI
  List<String> get primaryColors {
    return houseColours.split(' and ');
  }

  String get primaryColor {
    return primaryColors.isNotEmpty ? primaryColors.first : '';
  }

  String get secondaryColor {
    return primaryColors.length > 1 ? primaryColors.last : primaryColors.first;
  }

  @override
  List<Object?> get props => [
    id,
    name,
    houseColours,
    founder,
    animal,
    element,
    ghost,
    commonRoom,
    heads,
    traits,
    mascot,
    housePoints,
  ];
}
