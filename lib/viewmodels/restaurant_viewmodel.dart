import 'package:flutter/foundation.dart';
import '../models/restaurant.dart';
import '../services/restaurant_service.dart';

enum RestaurantState { loading, loaded, error }

class RestaurantViewModel extends ChangeNotifier {
  final RestaurantService _service = RestaurantService();
  
  RestaurantState _state = RestaurantState.loading;
  List<Restaurant> _restaurants = [];
  String? _errorMessage;

  RestaurantState get state => _state;
  List<Restaurant> get restaurants => _restaurants;
  String? get errorMessage => _errorMessage;

  RestaurantViewModel() {
    loadRestaurants();
  }

  Future<void> loadRestaurants() async {
    _state = RestaurantState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _restaurants = await _service.loadRestaurants();
      _state = RestaurantState.loaded;
      _errorMessage = null;
    } catch (e) {
      _state = RestaurantState.error;
      _errorMessage = e.toString();
    }
    
    notifyListeners();
  }

  Restaurant? getRestaurantById(String id) {
    try {
      return _restaurants.firstWhere((restaurant) => restaurant.id == id);
    } catch (e) {
      return null;
    }
  }
}

