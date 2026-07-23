import 'dart:convert';
import 'package:http/http.dart' as http;

class AiService {

  // 🔥 IMPORTANT: Replace IP if it changes
  static const String baseUrl = "http://10.250.28.116:9000/ask";

  static Future<String> askAI(String message) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "message": message,
        }),
      ).timeout(const Duration(seconds: 20)); // ⬅️ Added timeout

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data.containsKey("response")) {
          return data["response"];
        } else {
          return "Invalid server response.";
        }

      } else {
        return "Server error (${response.statusCode}).";
      }

    } catch (e) {
      print("🔥 AI SERVICE ERROR: $e"); // ⬅️ Helps debugging
      return "Connection error. Check backend or WiFi.";
    }
  }
}