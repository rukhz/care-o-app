import 'dart:convert';
import 'package:http/http.dart' as http;

class AgoraService {
       static const String baseUrl = "http://10.0.2.2:5000"; // ✅ Correct for Android Emulator
// Change if hosted online

  static Future<String?> fetchAgoraToken(String channelName) async {
    final Uri url =
        Uri.parse("$baseUrl/generateToken?channelName=$channelName");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["token"];
      } else {
        print("Failed to fetch token. Status: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Error fetching token: $e");
      return null;
    }
  }
}
