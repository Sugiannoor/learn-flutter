import 'package:flutter/material.dart';
import '../models/promo_model.dart';

/// Provider untuk manage floating promo widget state
/// Analoginya seperti Context API di React untuk global state management
class FloatingPromoProvider extends ChangeNotifier {
  bool _isVisible = true;
  Offset _position = const Offset(20, 100);
  PromoModel? _currentPromo;
  bool _isExpanded = false;

  bool get isVisible => _isVisible;
  Offset get position => _position;
  PromoModel? get currentPromo => _currentPromo;
  bool get isExpanded => _isExpanded;

  FloatingPromoProvider() {
    // Set initial promo
    if (SamplePromos.promos.isNotEmpty) {
      _currentPromo = SamplePromos.promos.first;
    }
  }

  /// Toggle visibility of floating widget
  void toggleVisibility() {
    _isVisible = !_isVisible;
    notifyListeners();
  }

  /// Hide floating widget
  void hide() {
    _isVisible = false;
    notifyListeners();
  }

  /// Show floating widget
  void show() {
    _isVisible = true;
    notifyListeners();
  }

  /// Update position when user drags the widget
  void updatePosition(Offset newPosition) {
    _position = newPosition;
    notifyListeners();
  }

  /// Set current promo to display
  void setPromo(PromoModel promo) {
    _currentPromo = promo;
    notifyListeners();
  }

  /// Toggle expanded state
  void toggleExpanded() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  /// Collapse the widget
  void collapse() {
    _isExpanded = false;
    notifyListeners();
  }

  /// Expand the widget
  void expand() {
    _isExpanded = true;
    notifyListeners();
  }

  /// Cycle through available promos
  void nextPromo() {
    if (_currentPromo == null || SamplePromos.promos.isEmpty) return;

    final currentIndex = SamplePromos.promos.indexOf(_currentPromo!);
    final nextIndex = (currentIndex + 1) % SamplePromos.promos.length;
    _currentPromo = SamplePromos.promos[nextIndex];
    notifyListeners();
  }
}
