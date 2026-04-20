import 'package:flutter/material.dart';
import '../models/quote_model.dart';
import '../data/quotes_data.dart';
import '../services/storage_service.dart';

class QuotesProvider extends ChangeNotifier {
  List<Quote> _allQuotes = [];
  List<Quote> _filteredQuotes = [];
  
  Set<String> _favoriteIds = {};
  List<String> _recentlyViewedIds = [];

  String _currentCategory = "All";
  String _currentMood = "All";
  String _searchQuery = "";

  QuotesProvider() {
    _loadQuotes();
    _favoriteIds = StorageService.getFavorites().toSet();
    _recentlyViewedIds = StorageService.getRecentlyViewed();
  }

  void _loadQuotes() {
    _allQuotes = quotesRawData.map((e) => Quote.fromJson(e)).toList();
    _filteredQuotes = List.from(_allQuotes);
    _allQuotes.shuffle(); // Shuffle once on load for randomness
  }

  // Getters
  List<Quote> get quotes => _filteredQuotes.isEmpty ? _allQuotes : _filteredQuotes;
  
  List<Quote> get favoriteQuotes => 
      _allQuotes.where((q) => _favoriteIds.contains(q.id)).toList();
      
  List<Quote> get recentlyViewedQuotes => _recentlyViewedIds
      .map((id) => _allQuotes.firstWhere((q) => q.id == id, orElse: () => _allQuotes.first))
      .toList();

  String get currentMood => _currentMood;


  Quote get quoteOfTheDay {
    if (_allQuotes.isEmpty) return Quote(id: '0', text: '', author: '', category: '', mood: '');
    // Simple logic: pick quote based on day of year
    int dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    return _allQuotes[dayOfYear % _allQuotes.length];
  }

  // Methods
  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    StorageService.saveFavorites(_favoriteIds.toList());
    notifyListeners();
  }

  void addToRecentlyViewed(String id) {
    if (_recentlyViewedIds.contains(id)) {
      _recentlyViewedIds.remove(id);
    }
    _recentlyViewedIds.insert(0, id);
    if (_recentlyViewedIds.length > 20) {
      _recentlyViewedIds = _recentlyViewedIds.sublist(0, 20);
    }
    StorageService.saveRecentlyViewed(_recentlyViewedIds);
    // Don't strongly notify listeners here immediately unless viewing history, to avoid rebuilding Home on every swipe unnecessarily.
  }

  void filterByCategory(String cat) {
    _currentCategory = cat;
    _searchQuery = ""; // Reset search
    _applyFilters();
  }

  void filterByMood(String mood) {
    _currentMood = mood;
    _searchQuery = "";
    _applyFilters();
  }

  void searchQuotes(String query) {
    _searchQuery = query.toLowerCase();
    _currentCategory = "All"; // Reset category 
    _currentMood = "All"; // Reset mood
    _applyFilters();
  }

  void shuffleQuotes() {
    _filteredQuotes.shuffle();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredQuotes = _allQuotes.where((q) {
      final matchesCategory = _currentCategory == "All" || q.category == _currentCategory;
      final matchesMood = _currentMood == "All" || q.mood == _currentMood;
      final matchesSearch = _searchQuery.isEmpty || 
                            q.text.toLowerCase().contains(_searchQuery) ||
                            q.author.toLowerCase().contains(_searchQuery) ||
                            q.category.toLowerCase().contains(_searchQuery);
                            
      return matchesCategory && matchesMood && matchesSearch;
    }).toList();
    notifyListeners();
  }

  // Helpers
  List<String> get allCategories {
    final cats = _allQuotes.map((e) => e.category).toSet().toList();
    cats.sort();
    return ["All", ...cats];
  }

  List<String> get allMoods {
    final moods = _allQuotes.map((e) => e.mood).toSet().toList();
    moods.sort();
    return ["All", ...moods];
  }
  
  Map<String, int> get categoryCounts {
    Map<String, int> counts = {};
    for (var q in _allQuotes) {
      counts[q.category] = (counts[q.category] ?? 0) + 1;
    }
    return counts;
  }
}
