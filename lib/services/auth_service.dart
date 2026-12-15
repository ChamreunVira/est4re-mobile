import 'package:estore_mobile/core/constrants/api_endpoints.dart';
import 'package:estore_mobile/core/network/api_client.dart';
import 'package:estore_mobile/models/user_model.dart';

class AuthService {
  final ApiClient _client;

  AuthService(this._client);

  Future<User> login({
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      ApiEndpoints.auth,
      {'email': email, 'password': password},
    );

    return User.fromJson(response.data);
  }

  Future<User> register({
    required String username,
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      ApiEndpoints.auth,
      {
        'username': username,
        'email': email,
        'password': password,
      },
    );

    return User.fromJson(response.data);
  }
}
