import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/user_model.dart';

class ApiService {
  static const String baseUrl =
      "http://10.0.2.2:8000"; // Android emulator localhost

  // Login
  static Future<String?> login(User user) async {
    final url = Uri.parse("$baseUrl/users/login");
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['access_token']; // return JWT token
    } else {
      return null;
    }
  }

  // Registration
  static Future<bool> register(User user) async {
    final url = Uri.parse("$baseUrl/users/register");
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    return response.statusCode == 200 || response.statusCode == 201;
  }

  //get events
  static Future<List<Map<String, dynamic>>> getEvents(String token) async {
    final url = Uri.parse("$baseUrl/events");
    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("Events fetched: $data"); // debug
      return List<Map<String, dynamic>>.from(data);
    } else {
      print("Failed to fetch events: ${response.statusCode}");
      return [];
    }
  }

  //book
  static Future<bool> bookEvent({
    required String token,
    required int eventId,
  }) async {
    final url = Uri.parse("$baseUrl/bookings/"); // trailing slash
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'event_id': eventId}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("Booking successful: ${response.body}");
      return true;
    } else {
      print("Booking failed: ${response.statusCode} - ${response.body}");
      return false;
    }
  }

  // Get all bookings of the logged-in user
  static Future<List<Map<String, dynamic>>> getBookings(String token) async {
    final url = Uri.parse("$baseUrl/bookings");
    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("Bookings fetched: $data");
      return List<Map<String, dynamic>>.from(data);
    } else {
      print(
        "Failed to fetch bookings: ${response.statusCode} - ${response.body}",
      );
      return [];
    }
  }

  static Future<void> cancelBooking(String bookingId, String token) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/bookings/$bookingId'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to cancel booking');
    }
  }
}
