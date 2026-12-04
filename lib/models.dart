class Seat {
  final String seatNumber, status;
  final String? customerName;
  final num seatId;
  final num? bookingId;

  new({
    required this.seatNumber,
    required this.status,
    required this.customerName,
    required this.seatId,
    required this.bookingId,
  });
}

class Movie {
  final List<Seat> seats;
  final num id;
  final String name, poster, showDate, showTime;

  new({
    required this.seats,
    required this.id,
    required this.name,
    required this.poster,
    required this.showDate,
    required this.showTime,
  });
}

class MovieModel {
  final List<Movie> movies;
  final bool status;

  new({required this.movies, required this.status});
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      movies: (json["data"] as List).map((e) {
        return Movie(
          seats: (e["seats"] as List).map((s) {
            return Seat(
              seatNumber: s["seatNumber"],
              status: s["status"],
              customerName: s["customerName"],
              seatId: s["seatId"],
              bookingId: s["bookingId"],
            );
          }).toList(),
          id: e["id"],
          name: e["name"],
          poster: e["poster"],
          showDate: e["showDate"],
          showTime: e["showTime"],
        );
      }).toList(),
      status: json["status"],
    );
  }
}

class ResponseModel {
  final bool status;

  new({required this.status});
  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(status: json["status"]);
  }
}
