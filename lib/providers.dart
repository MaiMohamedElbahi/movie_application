import 'package:flutter/foundation.dart';
import 'package:movie_application/models.dart';
import 'package:movie_application/services.dart';

class MovieProvider extends ChangeNotifier {
  MovieModel? getmodel;
  ResponseModel? responsemodel;

  Future<void> GetProvider() async {
    getmodel = await MovieService.GetMoviesService();
    notifyListeners();
  }

  Future<void> PostProvider({
    required String customerName,
    required num seatId,
    required num movieId,
  }) async {
    responsemodel = await MovieService.PostBookingService(
      customerName: customerName,
      seatId: seatId,
      movieId: movieId,
    );
    getmodel = await MovieService.GetMoviesService();
    notifyListeners();
  }

  Future<void> PutProvider({
    required String customerName,
    required num bookingId,
  }) async {
    responsemodel = await MovieService.PutBookingService(
      customerName: customerName,
      bookingId: bookingId,
    );
    getmodel = await MovieService.GetMoviesService();
    notifyListeners();
  }

  Future<void> DeleteProvider({required num bookingId}) async {
    responsemodel = await MovieService.DeleteBookingService(
      bookingId: bookingId,
    );
    getmodel = await MovieService.GetMoviesService();
    notifyListeners();
  }
}
