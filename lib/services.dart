import 'package:dio/dio.dart';
import 'package:movie_application/models.dart';

class MovieService {
  static Dio dio = Dio();

  static Future<MovieModel> GetMoviesService() async {
    final response = await dio.get("https://apimovie.runasp.net/api/Movies");
    return MovieModel.fromJson(response.data);
  }

  static Future<ResponseModel> PostBookingService({
    required String customerName,
    required num seatId,
    required num movieId,
  }) async {
    final response = await dio.post(
      "https://apimovie.runasp.net/api/Bookings",
      data: {
        "customerName": customerName,
        "seatId": seatId,
        "movieId": movieId,
      },
    );
    return ResponseModel.fromJson(response.data);
  }

  static Future<ResponseModel> PutBookingService({
    required String customerName,
    required num bookingId,
  }) async {
    final response = await dio.put(
      "https://apimovie.runasp.net/api/Bookings/$bookingId",
      data: {"customerName": customerName},
    );
    return ResponseModel.fromJson(response.data);
  }

  static Future<ResponseModel> DeleteBookingService({
    required num bookingId,
  }) async {
    final response = await dio.delete(
      "https://apimovie.runasp.net/api/Bookings/$bookingId",
    );
    return ResponseModel.fromJson(response.data);
  }
}
