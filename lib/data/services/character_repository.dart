import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:app/core/api/character_api_service.dart';
import 'package:app/features/characters/data/dto/character_dto.dart';
import 'package:app/features/characters/domain/entities/character.dart';

// --- Contrato do Repositório (camada de domínio) ---
// Esta classe abstrata define o que o repositório deve fazer.
// A UI se comunicará apenas com esta interface,
// sem se importar com a implementação interna.
abstract class CharacterRepository {
  Future<List<Character>> getCharacters(int page);
}

// --- Implementação do Repositório (camada de dados) ---
// Esta é a implementação concreta que usa o CharacterApiService
// para buscar os dados. Ela também é responsável por converter
// os DTOs (Data Transfer Objects) para as entidades de domínio (Character).
class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterApiService apiService;

  CharacterRepositoryImpl({required this.apiService});

  @override
  Future<List<Character>> getCharacters(int page) async {
    try {
      // Chama o serviço da API para buscar os DTOs.
      final List<CharacterDto> characterDtos = await apiService.fetchCharacters(page: page);

      // Mapeia cada CharacterDto para a entidade Character do domínio.
      // A camada de apresentação (UI) só vai trabalhar com a entidade Character,
      // não com os DTOs que são específicos da API.
      final characters = characterDtos.map((dto) => Character.fromDto(dto)).toList();
      return characters;
    } on Exception catch (e) {
      // Repassa a exceção com uma mensagem amigável para a camada superior.
      // O UI pode usar essa mensagem para mostrar um erro ao usuário.
      debugPrint('Erro no repositório: ${e.toString()}');
      throw Exception('Não foi possível carregar os personagens. Tente novamente mais tarde.');
    }
  }
}

// --- Modelos de exemplo para tornar o código executável ---
// NOTA: Em um projeto real, estas classes estariam em seus próprios arquivos.

// Exemplo da entidade de domínio que a UI usa
class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String image;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.image,
  });

  factory Character.fromDto(CharacterDto dto) {
    return Character(
      id: dto.id,
      name: dto.name,
      status: dto.status,
      species: dto.species,
      image: dto.image,
    );
  }
}

// Exemplo do DTO (Data Transfer Object) da API
class CharacterDto {
  final int id;
  final String name;
  final String status;
  final String species;
  final String image;

  CharacterDto({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.image,
  });

  factory CharacterDto.fromJson(Map<String, dynamic> json) {
    return CharacterDto(
      id: json['id'] as int,
      name: json['name'] as String,
      status: json['status'] as String,
      species: json['species'] as String,
      image: json['image'] as String,
    );
  }
}

// Exemplo simples do serviço da API para fins de demonstração
class CharacterApiService {
  Future<List<CharacterDto>> fetchCharacters({required int page}) async {
    // Simula a chamada de rede.
    await Future.delayed(const Duration(seconds: 1));
    if (page > 3) {
      // Simula uma resposta de erro para páginas além da 3
      throw Exception('Erro na API: página não encontrada.');
    }
    // Simula a lista de DTOs retornada pela API.
    return [
      CharacterDto(
        id: (page - 1) * 20 + 1,
        name: 'Rick Sanchez',
        status: 'Alive',
        species: 'Human',
        image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
      ),
      CharacterDto(
        id: (page - 1) * 20 + 2,
        name: 'Morty Smith',
        status: 'Alive',
        species: 'Human',
        image: 'https://rickandmortyapi.com/api/character/avatar/2.jpeg',
      ),
    ];
  }
}
