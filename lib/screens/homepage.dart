import 'package:flutter/material.dart';
import 'package:movie_application/providers.dart';
import 'package:movie_application/widgets/movietile.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MovieProvider>(
        builder: (context, value, child) {
          final movies = value.getmodel?.movies;
          if (movies == null) {
            value.GetProvider();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: movies.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: MovieTile(movie: movies[index]),
                );
              },
            );
          }
        },
      ),
    );
  }
}
