// lib/data/models/episode_model.dart

import 'package:flutter/foundation.dart';

/// Modelo de dados para um episódio.
/// Representa a estrutura de um episódio conforme a API.
@immutable
class EpisodeModel {
  final int id;
  final String name;
  final String airDate;
  final String episode;
  final List<String> characters;
  final String url;

  const EpisodeModel({
    required this.id,
    required this.name,
    required this.airDate,
    required this.episode,
    required this.characters,
    required this.url,
  });

  /// Construtor de fábrica para criar uma instância de EpisodeModel a partir de um mapa JSON.
  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      id: json['id'] as int,
      name: json['name'] as String,
      airDate: json['air_date'] as String,
      episode: json['episode'] as String,
      characters: List<String>.from(json['characters']),
      url: json['url'] as String,
    );
  }

  /// Converte a instância de EpisodeModel para um mapa JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'air_date': airDate,
      'episode': episode,
      'characters': characters,
      'url': url,
    };
  }
}
