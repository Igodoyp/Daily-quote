import 'dart:convert';
import 'package:http/http.dart' as http; // Necesitas agregar http en pubspec.yaml
import '../models/idea_model.dart';

class IdeaRemoteDataSource {
  Future<IdeaModel> fetchIdeaFromApi() async {
    final response = await http.get(
      Uri.parse('https://cors-anywhere.herokuapp.com/https://type.fit/api/quotes'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      final random = (data..shuffle()).first;
      return IdeaModel.fromJson(random);
    } else {
      throw Exception('API Error');
    }
  }
}