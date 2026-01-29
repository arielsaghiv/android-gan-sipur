import 'package:flutter/foundation.dart';
import '../models/menu_item.dart';
import '../utils/mock_data.dart';

class MenuProvider with ChangeNotifier {
  List<MenuItem> _menuItems = [];
  List<String> _categories = [];
  String _selectedCategory = 'הכל';
  bool _isLoading = false;
  String? _error;

  List<MenuItem> get menuItems {
    if (_selectedCategory == 'הכל') {
      return _menuItems;
    }
    return _menuItems.where((item) => item.category == _selectedCategory).toList();
  }

  List<MenuItem> get allMenuItems => _menuItems;

  List<String> get categories => _categories;

  String get selectedCategory => _selectedCategory;

  bool get isLoading => _isLoading;

  String? get error => _error;

  MenuProvider() {
    loadMenuItems();
  }

  Future<void> loadMenuItems() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      _menuItems = MockData.getMenuItems();
      _categories = MockData.getCategories();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load menu items: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  MenuItem? getMenuItem(String id) {
    try {
      return _menuItems.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  List<MenuItem> getMenuItemsByCategory(String category) {
    if (category == 'הכל') {
      return _menuItems;
    }
    return _menuItems.where((item) => item.category == category).toList();
  }

  Future<void> refresh() async {
    await loadMenuItems();
  }
}
