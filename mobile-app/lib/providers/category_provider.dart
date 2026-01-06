import 'package:flutter/foundation.dart';
import '../models/category_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class CategoryProvider with ChangeNotifier {
  final ApiService _apiService = ApiService.instance;
  final StorageService _storage = StorageService.instance;

  List<CategoryModel> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<CategoryModel> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCategories({bool forceRefresh = false}) async {
    _setLoading(true);
    _clearError();

    try {
      if (forceRefresh) {
        // Fetch from API
        final data = await _apiService.getCategories();
        _categories = data.map((json) => CategoryModel.fromJson(json)).toList();

        // If no categories, add defaults
        if (_categories.isEmpty) {
          _categories = CategoryModel.defaults;
        }

        // Save to local storage
        await _storage.saveCategories(_categories);
      } else {
        // Load from local storage first
        _categories = await _storage.getAllCategories();

        // If empty, load defaults
        if (_categories.isEmpty) {
          _categories = CategoryModel.defaults;
          await _storage.saveCategories(_categories);
        }

        // Then sync in background
        _syncCategories();
      }

      notifyListeners();
    } catch (e) {
      _setError('Failed to load categories');

      // Load defaults as fallback
      _categories = CategoryModel.defaults;
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> _syncCategories() async {
    try {
      final data = await _apiService.getCategories();
      _categories = data.map((json) => CategoryModel.fromJson(json)).toList();

      if (_categories.isEmpty) {
        _categories = CategoryModel.defaults;
      }

      await _storage.saveCategories(_categories);
      notifyListeners();
    } catch (e) {
      print('Background category sync failed: $e');
    }
  }

  Future<void> createCategory(CategoryModel category) async {
    _setLoading(true);
    _clearError();

    try {
      // Create in backend
      final response = await _apiService.createCategory(category.toJson());
      final createdCategory = CategoryModel.fromJson(response);

      // Save to local storage
      await _storage.saveCategory(createdCategory);

      // Add to list
      _categories.add(createdCategory);
      notifyListeners();
    } catch (e) {
      _setError('Failed to create category');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  CategoryModel? getCategoryById(String id) {
    try {
      return _categories.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _error = message;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }
}
