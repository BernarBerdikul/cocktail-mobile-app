import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/cocktail_model.dart';

abstract class CocktailRemoteDataSource {
  Future<List<CocktailModel>> getCocktails();
  Future<List<CocktailModel>> searchCocktails(String query);
  Future<CocktailModel> getCocktailDetails(String id);
  Future<List<CocktailModel>> filterByCategory(String category);
  Future<List<CocktailModel>> filterByAlcoholic(String alcoholic);
}

class CocktailRemoteDataSourceImpl implements CocktailRemoteDataSource {
  CocktailRemoteDataSourceImpl({required this.client});

  final Dio client;

  @override
  Future<List<CocktailModel>> getCocktails() async {
    // TheCocktailDB API не поддерживает пагинацию напрямую
    // Загружаем коктейли по нескольким буквам алфавита для большего разнообразия
    final letters = ['a', 'b', 'c', 'd', 'e', 'm', 's', 't'];
    final allCocktails = <CocktailModel>[];
    final seenIds = <String>{};

    for (final letter in letters) {
      try {
        final cocktails = await _fetchList(
          ApiConstants.searchEndpoint,
          {ApiConstants.searchParam: letter},
        );
        
        // Добавляем только уникальные коктейли
        for (final cocktail in cocktails) {
          if (!seenIds.contains(cocktail.id)) {
            seenIds.add(cocktail.id);
            allCocktails.add(cocktail);
          }
        }
      } catch (_) {
        // Игнорируем ошибки для отдельных букв, продолжаем загрузку
        continue;
      }
    }

    if (allCocktails.isEmpty) throw ServerException();
    return allCocktails;
  }

  @override
  Future<List<CocktailModel>> searchCocktails(String query) => _fetchList(
        ApiConstants.searchEndpoint,
        {ApiConstants.searchParam: query},
      );

  @override
  Future<CocktailModel> getCocktailDetails(String id) async {
    final list = await _fetchList(
      ApiConstants.lookupEndpoint,
      {ApiConstants.idParam: id},
    );
    if (list.isEmpty) throw ServerException();
    return list.first;
  }

  @override
  Future<List<CocktailModel>> filterByCategory(String category) => _fetchList(
        ApiConstants.filterEndpoint,
        {ApiConstants.categoryParam: category},
      );

  @override
  Future<List<CocktailModel>> filterByAlcoholic(String alcoholic) =>
      _fetchList(
        ApiConstants.filterEndpoint,
        {ApiConstants.alcoholicParam: alcoholic},
      );

  /// Shared fetch + parse logic for all list endpoints.
  Future<List<CocktailModel>> _fetchList(
    String endpoint,
    Map<String, dynamic> queryParams,
  ) async {
    try {
      final response = await client.get(
        '${ApiConstants.baseUrl}$endpoint',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final drinks = response.data['drinks'];
        if (drinks == null || drinks is! List || drinks.isEmpty) return [];
        return drinks
            .map(
              (json) =>
                  CocktailModel.fromJson(json as Map<String, dynamic>),
            )
            .toList();
      }
      throw ServerException();
    } on ServerException {
      rethrow;
    } catch (_) {
      throw ServerException();
    }
  }
}
