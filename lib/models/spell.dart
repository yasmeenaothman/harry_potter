import 'package:equatable/equatable.dart';

class Spell extends Equatable {
  final String id;
  final String name;
  final String incantation;
  final String effect;
  final bool canBeVerbal;
  final String type;
  final String light;
  final String creator;
  final bool isFavorite;

  const Spell({
    required this.id,
    required this.name,
    required this.incantation,
    required this.effect,
    required this.canBeVerbal,
    required this.type,
    required this.light,
    required this.creator,
    this.isFavorite = false,
  });

  factory Spell.fromJson(Map<String, dynamic> json) {
    return Spell(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      incantation: json['incantation'] ?? '',
      effect: json['effect'] ?? '',
      canBeVerbal: json['canBeVerbal'] ?? true,
      type: json['type'] ?? '',
      light: json['light'] ?? '',
      creator: json['creator'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'incantation': incantation,
      'effect': effect,
      'canBeVerbal': canBeVerbal,
      'type': type,
      'light': light,
      'creator': creator,
      'isFavorite': isFavorite,
    };
  }

  Spell copyWith({
    String? id,
    String? name,
    String? incantation,
    String? effect,
    bool? canBeVerbal,
    String? type,
    String? light,
    String? creator,
    bool? isFavorite,
  }) {
    return Spell(
      id: id ?? this.id,
      name: name ?? this.name,
      incantation: incantation ?? this.incantation,
      effect: effect ?? this.effect,
      canBeVerbal: canBeVerbal ?? this.canBeVerbal,
      type: type ?? this.type,
      light: light ?? this.light,
      creator: creator ?? this.creator,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    incantation,
    effect,
    canBeVerbal,
    type,
    light,
    creator,
    isFavorite,
  ];
}
