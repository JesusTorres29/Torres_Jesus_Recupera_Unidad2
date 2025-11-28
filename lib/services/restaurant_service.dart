import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/restaurant.dart';

class RestaurantService {
  Future<List<Restaurant>> loadRestaurants() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/restaurantes.json');
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      
      return jsonList.asMap().entries.map((entry) {
        final index = entry.key;
        final json = entry.value as Map<String, dynamic>;
        return Restaurant.fromJson(json, generatedId: index.toString());
      }).toList();
    } catch (e) {
      throw Exception('Error al cargar los restaurantes: $e');
    }
  }
}

