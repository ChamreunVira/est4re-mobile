import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String apiUrl = dotenv.env['BASE_URL'] ?? "http://localhost:8000/api";

}