import 'package:dio/dio.dart';
import 'package:gallery/core/network/dio_client.dart';

class AuthService {
  String? _token;

  Future<String> login() async {
    final response = await dio.post(
      'token',
      data: {
        'grant_type': 'password',
        'username': 'v@example.com',
        'password': '12345678',
        'client_id': '123',
        'client_secret': '123',
      },
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
      ),
    );
    _token = response.data['access_token'];
    return _token!;
  }

  String? get token => _token;
}
