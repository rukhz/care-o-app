import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: "http://10.0.2.2:5000"));

  Future<String?> fetchAgoraToken(String channelName) async {
    try {
      final response = await _dio.get('/generateToken', queryParameters: {
        'channelName': channelName,
      });

      if (response.statusCode == 200) {
        return response.data['token'];
      } else {
        print("Error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Dio Error: $e");
      return null;
    }
  }
}
