import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'http://telcopedia.jagoankode.my.id';

  // ================= TOKEN =================
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<Map<String, String>> authHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // ================= LOGIN =================
  static Future<http.Response> login(Map<String, dynamic> body) async {
    final uri = Uri.parse('$baseUrl/api/login');

    final res = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      await saveToken(data['token']);
    }

    return res;
  }

  // ================= PRODUCTS =================
  static Future<List<dynamic>> fetchProducts() async {
    final uri = Uri.parse('$baseUrl/api/admin/products');

    final res = await http.get(uri, headers: await authHeaders());

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    }

    throw Exception('Failed load products: ${res.statusCode}');
  }

  static Future<bool> deleteProduct(int id) async {
    final uri = Uri.parse('$baseUrl/api/admin/products/$id');

    final res = await http.delete(uri, headers: await authHeaders());

    return res.statusCode == 200 || res.statusCode == 204;
  }

  // ================= USERS =================
  static Future<List<dynamic>> fetchUsers() async {
    final uri = Uri.parse('$baseUrl/api/admin/users');

    final res = await http.get(uri, headers: await authHeaders());

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    }

    throw Exception('Failed load users: ${res.statusCode}');
  }

  static Future<bool> deleteUser(int id) async {
    final uri = Uri.parse('$baseUrl/api/admin/users/$id');

    final res = await http.delete(uri, headers: await authHeaders());

    return res.statusCode == 200 || res.statusCode == 204;
  }

  // ================= VOUCHERS =================
  static Future<List<dynamic>> fetchVouchers() async {
    final uri = Uri.parse('$baseUrl/api/admin/vouchers');

    final res = await http.get(uri, headers: await authHeaders());

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    }

    throw Exception('Failed load vouchers: ${res.statusCode}');
  }

  static Future<bool> deleteVoucher(int id) async {
    final uri = Uri.parse('$baseUrl/api/admin/vouchers/$id');

    final res = await http.delete(uri, headers: await authHeaders());

    return res.statusCode == 200 || res.statusCode == 204;
  }

  // ================= LOGOUT =================
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }
}
