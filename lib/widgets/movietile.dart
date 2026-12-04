import 'package:flutter/material.dart';
import 'package:movie_application/models.dart';
import 'package:movie_application/screens/details.dart';

class MovieTile extends StatelessWidget {
  final Movie movie;
  const new({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 600,
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Details(movie: movie)),
          ),
          child: ListTile(
            tileColor: const Color.fromARGB(255, 232, 252, 255),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(5),
            ),
            leading: Image.network(
              movie.poster,
              errorBuilder: (context, error, stackTrace) => Icon(Icons.image),
            ),
            title: (Text(movie.name)),
            subtitle: Text(movie.showDate),
          ),
        ),
      ),
    );
  }
}
