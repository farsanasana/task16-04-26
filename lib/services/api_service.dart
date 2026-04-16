
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:newapp/models/todo_model.dart';


class MovieService {
  final String apiKey =   "https://www.omdbapi.com/";
final String mykey= "b4b9f4be";
  Future<List<Movie>> fetchMovies(String query, int page) async {
   final url =
    "https://www.omdbapi.com/?apikey=$mykey&s=$query&page=$page";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['Search'] != null) {
        return (data['Search'] as List)
            .map((e) => Movie.fromJson(e))
            .toList();
      } else {
        return [];
      }
    } else {
      throw Exception("Failed");
    }
  }
  Future<Map<String, dynamic>> fetchMovieDetails(String imdbID) async {
  final url =
      "https://www.omdbapi.com/?apikey=$mykey&i=$imdbID&plot=full";

  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Failed");
  }
}
}