import 'package:flutter/material.dart';

class SearchHistoryProvider with ChangeNotifier {
  final List<String> _history = [];

  List<String> get history => _history;

  void addSearch(String query) {
    if (query.isNotEmpty && !_history.contains(query)) {
      _history.insert(0, query);
      notifyListeners();
    }
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
}
