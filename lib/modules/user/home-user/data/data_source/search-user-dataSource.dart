import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../models/search-user-model.dart';


class HallDataSource {
  final String baseUrl;


  HallDataSource({required this.baseUrl});

  Future<List<Hall>> searchHalls({String? name, String? location, int? capacity}) async {
    final url = Uri.parse('$baseUrl/halls/costumeSearch');
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
    final response = await http.post(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        if (name != null && name.isNotEmpty) "name": name,
        if (capacity != null) "capacity": capacity,
        if (location != null && location.isNotEmpty) "location": location,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List halls = data["halls"];
      return halls.map((e) => Hall.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch halls");
    }
  }
}
