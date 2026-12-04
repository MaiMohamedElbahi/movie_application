import 'package:flutter/material.dart';
import 'package:movie_application/models.dart';
import 'package:movie_application/screens/booked.dart';
import 'package:movie_application/screens/notbooked.dart';
import 'package:movie_application/widgets/movietile.dart';

class Details extends StatelessWidget {
  final Movie movie;
  const new({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MovieTile(movie: movie),
            SizedBox(height: 20),
            SizedBox(
              width: 800,
              height: 600,
              child: GridView.builder(
                itemCount: movie.seats.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 1,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            movie.seats[index].status == "Available"
                            ? Notbooked(
                                seatId: movie.seats[index].seatId,
                                movieId: movie.id,
                              )
                            : Booked(
                                seatId: movie.seats[index].seatId,
                                movieId: movie.id,
                              ),
                      ),
                    ),
                    child: Card(
                      elevation: 3,
                      color: movie.seats[index].status == "Available"
                          ? const Color.fromARGB(255, 232, 252, 255)
                          : const Color.fromARGB(255, 255, 173, 173),
                      child: Center(child: Text(movie.seats[index].seatNumber)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
