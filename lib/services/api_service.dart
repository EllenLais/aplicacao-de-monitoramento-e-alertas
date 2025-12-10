import 'package:http/http.dart' as http;

class ApiService {
  Future<String> fetchStatus() async {
    final url = Uri.parse("https://api.github.com/zen");

    final res = await http.get(url);

    return res.statusCode == 200
        ? res.body
        : "Erro ao buscar status";
  }
}
