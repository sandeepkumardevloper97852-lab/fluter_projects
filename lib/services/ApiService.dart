import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_new_project_indivitual/Models/Product.dart';
import 'package:flutter_new_project_indivitual/Models/ServiceModel.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com/';
  static const String brandBizUrl = 'https://home.brandbiz.co.in/api/v1';

  // Existing Product API
  static Future<List<Product>> getAllProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products'));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  // ... (keep other existing methods if needed, but adding new ones)

  static Future<Map<String, dynamic>> getAllServices() async {
    try {
      final response = await http.get(Uri.parse('$brandBizUrl/all-services'));

      if (response.statusCode == 200) {
        return {
          'success': true,
          'data': jsonDecode(response.body),
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to load services: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Error fetching services: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> getServiceDetails(int id) async {
    try {
      final response = await http.get(Uri.parse('$brandBizUrl/service-details/$id'));

      if (response.statusCode == 200 || response.statusCode == 201) {
         final data = jsonDecode(response.body);
         // Handle potential wrapping key if present, otherwise return data
         return {
           'success': true,
           'data': data,
         };
      } else {
        return {
          'success': false,
          'message': 'Failed to load service details: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Error fetching service details: $e',
      };
    }
  }
  
  static Future<Product> getProductById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products/$id'));

      if (response.statusCode == 200) {
        return Product.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching product: $e');
    }
  }

  static Future<List<String>> getCategories() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products/categories'));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((category) => category.toString()).toList();
      } else {
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  static Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await http.get(
          Uri.parse('$baseUrl/products/category/$category')
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching products by category: $e');
    }
  }
}
