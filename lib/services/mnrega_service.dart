import 'dart:convert';
import 'package:http/http.dart' as http;

class MnregaService {

  static Future<List<dynamic>> fetchData() async {

    final url = Uri.parse(
      "https://opensheet.elk.sh/132wAq7oAt_hqvhEl9X1c82gzUd9wnMQrh-0VCrJvnKM/data"
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {

      return json.decode(response.body);

    } else {

      throw Exception("Failed to load MNREGA data");

    }
  }
}