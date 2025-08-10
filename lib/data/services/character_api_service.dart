// lib/data/services/character_api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:meu_app/data/models/character_model.dart';

/// Um serviço para fazer chamadas à API do Rick and Morty para obter dados de personagens.
class CharacterApiService {
  static const String _baseUrl = 'https://rickandmortyapi.com/api/character';

  /// Busca uma lista de personagens da API com suporte a paginação.
  ///
  /// Retorna um [Future] que resolve para um mapa contendo a lista de
  /// personagens (`characters`) e um booleano (`hasMorePages`) indicando
  /// se há mais páginas disponíveis.
  ///
  /// Lida com erros de rede e respostas de API com falha.
  Future<Map<String, dynamic>> fetchCharacters(int page) async {
    final url = Uri.parse('$_baseUrl?page=$page');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> results = data['results'];
        final nextPageUrl = data['info']['next'];

        final characters = results.map((json) {
          return CharacterModel.fromJson(json);
        }).toList();

        return {
          'characters': characters,
          'hasMorePages': nextPageUrl != null,
        };
      } else {
        // Lidar com respostas de erro da API (por exemplo, 404, 500)
        throw Exception(
            'Falha ao carregar os personagens. Código de status: ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      // Lidar com erros de conexão de rede
      throw Exception('Erro de conexão: ${e.message}. Verifique sua internet.');
    } catch (e) {
      // Lidar com outros erros inesperados
      throw Exception('Ocorreu um erro inesperado: $e');
    }
  }
}
