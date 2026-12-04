import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../catalog/domain/catalog_item.dart';

abstract interface class CatalogRepository {
  Future<List<CatalogItem>> loadBrowse(String brand, {bool worldRegion = false});
  Future<List<CatalogItem>> search(String query);
}

class ApiCatalogRepository implements CatalogRepository {
  ApiCatalogRepository({required this.baseUrl, http.Client? client}) : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  @override
  Future<List<CatalogItem>> loadBrowse(String brand, {bool worldRegion = false}) async {
    final uri = Uri.parse('$baseUrl/api/catalog/category').replace(queryParameters: {
      'brand': brand,
      'tab': 'All',
      if (!worldRegion) 'region': 'IN',
    });
    final response = await _client.get(uri, headers: const {'Accept': 'application/json'});
    if (response.statusCode != 200) {
      throw Exception('API HTTP ${response.statusCode}: $uri');
    }
    final decoded = jsonDecode(response.body);
    final list = decoded is List
        ? decoded
        : decoded is Map
            ? (decoded['data'] ?? decoded['items'] ?? decoded['results'] ?? const <dynamic>[])
            : const <dynamic>[];
    if (list is! List) return const [];
    return list.whereType<Map>().map((e) => CatalogItem.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  @override
  Future<List<CatalogItem>> search(String query) async {
    final uri = Uri.parse('$baseUrl/api/catalog/search').replace(queryParameters: {'query': query, 'limit': '24'});
    final response = await _client.get(uri, headers: const {'Accept': 'application/json'});
    if (response.statusCode != 200) throw Exception('API HTTP ${response.statusCode}');
    final decoded = jsonDecode(response.body);
    final list = decoded is Map ? (decoded['data'] ?? decoded['items'] ?? decoded['results'] ?? const <dynamic>[]) : decoded;
    if (list is! List) return const [];
    return list.whereType<Map>().map((e) => CatalogItem.fromJson(Map<String, dynamic>.from(e))).toList();
  }
}
