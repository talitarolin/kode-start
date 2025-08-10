// lib/data/models/character_model.dart

import 'package:flutter/foundation.dart';

/// Modelo de dados para a localização/origem de um personagem.
/// Esta classe é usada dentro do CharacterModel para mapear os objetos de
/// 'origin' e 'location' da API.
@immutable
class LocationModel {
  final String name;
  final String url;

  const LocationModel({
    required this.name,
    required this.url,
  });

  /// Construtor de fábrica para criar uma instância de LocationModel a partir de um mapa JSON.
  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'] as String,
      url: json['url'] as String,
    );
  }

  /// Converte a instância de LocationModel para um mapa JSON.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': url,
    };
  }
}

/// Modelo de dados principal para um personagem.
/// Esta classe representa a estrutura completa de um personagem conforme a API
/// e inclui um campo extra para a funcionalidade de favoritos.
@immutable
class CharacterModel {
  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final LocationModel origin;
  final LocationModel location;
  final String image;
  final List<String> episode;
  final String url;

  // Campo adicional para a funcionalidade de favoritos.
  final bool isFavorite;

  const CharacterModel({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
    required this.episode,
    required this.url,
    this.isFavorite = false,
  });

  /// Construtor de fábrica para criar uma instância de CharacterModel a partir de um mapa JSON.
  /// O campo 'isFavorite' é inicializado como 'false' por padrão.
  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] as int,
      name: json['name'] as String,
      status: json['status'] as String,
      species: json['species'] as String,
      type: json['type'] as String,
      gender: json['gender'] as String,
      origin: LocationModel.fromJson(json['origin']),
      location: LocationModel.fromJson(json['location']),
      image: json['image'] as String,
      episode: List<String>.from(json['episode']),
      url: json['url'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  /// Converte a instância de CharacterModel para um mapa JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'species': species,
      'type': type,
      'gender': gender,
      'origin': origin.toJson(),
      'location': location.toJson(),
      'image': image,
      'episode': episode,
      'url': url,
      'isFavorite': isFavorite,
    };
  }

  /// Cria uma nova instância de CharacterModel com valores modificados.
  /// Útil para atualizar o estado de um objeto de forma imutável.
  CharacterModel copyWith({
    int? id,
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
    LocationModel? origin,
    LocationModel? location,
    String? image,
    List<String>? episode,
    String? url,
    bool? isFavorite,
  }) {
    return CharacterModel(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      species: species ?? this.species,
      type: type ?? this.type,
      gender: gender ?? this.gender,
      origin: origin ?? this.origin,
      location: location ?? this.location,
      image: image ?? this.image,
      episode: episode ?? this.episode,
      url: url ?? this.url,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
