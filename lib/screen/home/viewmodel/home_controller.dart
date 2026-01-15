import 'package:flutter/material.dart';
import 'package:veida_labs/utils/app_strings.dart';

/// Simple controller to manage the query text and AI answer state.
///
/// This keeps all state / side-effects in one place instead of in the widgets
/// themselves, which makes the UI easier to reason about and test.
class HomeController extends ChangeNotifier {
  String _query = '';
  String _answer = AppStrings.defaultRagAnswer;
  bool _isLoading = false;
  bool _hasAnimatedAnswerOnce = false;

  String get query => _query;
  String get answer => _answer;
  bool get isLoading => _isLoading;
  bool get hasAnimatedAnswerOnce => _hasAnimatedAnswerOnce;

  /// Update the query while the user types.
  void updateQuery(String value) {
    _query = value.trim();
    notifyListeners();
  }

  /// A fake "send to AI" handler to showcase async state management.
  ///
  /// In a real app you would:
  /// - validate and sanitize user input,
  /// - send the request over HTTPS to a backend,
  /// - avoid logging any sensitive content.
  Future<void> submitQuery() async {
    if (_query.isEmpty || _isLoading) return;

    _isLoading = true;
    notifyListeners();

    // Simulate network latency.
    await Future<void>.delayed(const Duration(milliseconds: 800));

    _answer =
        'Here is a brief RAG-style explanation for: "$_query"\n\n'
        'RAG systems first retrieve relevant context from external data sources, '
        'then feed that context into a language model so the final answer is both '
        'grounded and more accurate.';

    _isLoading = false;
    _hasAnimatedAnswerOnce = true;
    notifyListeners();
  }
}