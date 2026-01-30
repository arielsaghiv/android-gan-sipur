import 'package:flutter/foundation.dart';
import '../models/menu_item.dart';
import '../services/menu_service.dart';

class MenuProvider with ChangeNotifier {
  final MenuService _menuService = MenuService();
  
  List<MenuItem> _menuItems = [];
  List<String> _categories = [];
  String _selectedCategory = 'הכל';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;

  List<MenuItem> get menuItems {
    var items = _menuItems;
    
    // Apply category filter
    if (_selectedCategory != 'הכל') {
      items = items.where((item) => item.category == _selectedCategory).toList();
    }
    
    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      items = items.where((item) =>
        item.name.toLowerCase().contains(query) ||
        item.description.toLowerCase().contains(query)
      ).toList();
    }
    
    return items;
  }

  List<MenuItem> get allMenuItems => _menuItems;

  List<String> get categories => _categories;

  String get selectedCategory => _selectedCategory;
  
  String get searchQuery => _searchQuery;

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
      // Load menu from service (will use JSON file)
      _menuItems = await _menuService.getMenu();
      
      // Extract unique categories from menu items
      final categorySet = <String>{'הכל'};
      for (var item in _menuItems) {
        categorySet.add(item.category);
      }
      _categories = categorySet.toList();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'שגיאה בטעינת התפריט: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
  
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
  
  void clearSearch() {
    _searchQuery = '';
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
