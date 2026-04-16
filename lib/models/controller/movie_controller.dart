import 'package:get/get.dart';
import 'package:newapp/models/todo_model.dart';
import 'package:newapp/services/api_service.dart';


class MovieController extends GetxController {
  var movies = <Movie>[].obs;
  var isLoading = false.obs;
  var page = 1;
  var query = "avengers".obs;

  final service = MovieService();

  @override
  void onInit() {
    fetchMovies();
    super.onInit();
  }

  void fetchMovies() async {
    try {
      isLoading(true);

      final result = await service.fetchMovies(query.value, page);

      movies.assignAll(result);
    } finally {
      isLoading(false);
    }
  }

  void searchMovies(String value) {
    query.value = value;
    page = 1;
    fetchMovies();
  }

  void loadMore() async {
    page++;
    final result = await service.fetchMovies(query.value, page);
    movies.addAll(result);
  }
  var movieDetails = {}.obs;
var isDetailsLoading = false.obs;

void fetchDetails(String imdbID) async {
  try {
    isDetailsLoading(true);

    final data = await service.fetchMovieDetails(imdbID);

    movieDetails.value = data;
  } finally {
    isDetailsLoading(false);
  }
}
var selectedDate = 3.obs;
var selectedTime = 0.obs;

void selectDate(int index) {
  selectedDate.value = index;
}

void selectTime(int index) {
  selectedTime.value = index;
}
}