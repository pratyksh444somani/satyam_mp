import 'dart:convert';
import 'package:http/http.dart' as http;

class RationService {

  static const String apiUrl =
      "https://opensheet.elk.sh/1BPwLTiZH9nzvcXN9IiV1J3-pJvLW7L8u9en6d-9rkes/ration";

  static Future<List<dynamic>> fetchRationData() async {

    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {

      return jsonDecode(response.body);

    } else {

      throw Exception("Failed to load ration data");

    }
  }
}