import 'package:flutter/foundation.dart';

import '../../platform/domain/ott_platform.dart';
import '../catalog/domain/catalog_item.dart';
import '../catalog/data/catalog_repository.dart';

class FlixBoxProvider extends ChangeNotifier {
  FlixBoxProvider({required CatalogRepository repository}) : _repository = repository;

  final CatalogRepository _repository;
  OttPlatform selectedPlatform = ottPlatforms.first;
  bool isLoading = false;
  String? error;
  List<CatalogItem> items = const [];
  String industry = 'All';
  String typeFilter = 'all';
  String genreFilter = 'All';
  bool worldRegion = false;

  Future<void> load({bool refresh = false}) async {
    if (isLoading && !refresh) return;
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      items = await _repository.loadBrowse(selectedPlatform.apiBrand, worldRegion: worldRegion);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void selectPlatform(OttPlatform platform) {
    if (selectedPlatform.id == platform.id) return;
    selectedPlatform = platform;
    items = const [];
    notifyListeners();
    load();
  }

  void setIndustry(String value) {
    industry = value;
    notifyListeners();
  }

  void setTypeFilter(String value) {
    typeFilter = value;
    notifyListeners();
  }

  void setGenreFilter(String value) {
    genreFilter = value;
    notifyListeners();
  }

  void toggleWorldRegion() {
    worldRegion = !worldRegion;
    notifyListeners();
    load(refresh: true);
  }
}
