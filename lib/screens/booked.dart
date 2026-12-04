import 'package:flutter/material.dart';
import 'package:movie_application/providers.dart';
import 'package:movie_application/screens/details.dart';
import 'package:movie_application/widgets/movietile.dart';
import 'package:provider/provider.dart';

class Booked extends StatelessWidget {
  final num seatId, movieId;
  const new({super.key, required this.seatId, required this.movieId});

  @override
  Widget build(BuildContext context) {
    final namecont = TextEditingController();
    final formkey = GlobalKey<FormState>();
    final prov = context.read<MovieProvider>();
    final currentmovie = prov.getmodel!.movies
        .firstWhere((element) => element.id == movieId)
        .seats
        .firstWhere((e) => e.seatId == seatId);
    namecont.text = currentmovie.customerName!;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("book"),
        backgroundColor: const Color.fromARGB(255, 172, 199, 221),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Details(
                  movie: prov.getmodel!.movies.firstWhere(
                    (element) => element.id == movieId,
                  ),
                ),
              ),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: Container(
          width: 800,
          height: 600,
          color: const Color.fromARGB(255, 232, 252, 255),
          child: Form(
            key: formkey,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MovieTile(
                    movie: prov.getmodel!.movies.firstWhere(
                      (element) => element.id == movieId,
                    ),
                  ),
                  SizedBox(height: 30),
                  TextFormField(
                    decoration: InputDecoration(
                      label: Text("Name"),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    controller: namecont,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your name.";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 350),
                  Row(
                    children: [
                      SizedBox(
                        width: 300,
                        height: 45,
                        child: FilledButton(
                          onPressed: () async {
                            if (formkey.currentState!.validate()) {
                              await prov.PutProvider(
                                customerName: namecont.text,
                                bookingId: currentmovie.bookingId!,
                              );
                              if (prov.responsemodel!.status) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Details(
                                      movie: prov.getmodel!.movies.firstWhere(
                                        (element) => element.id == movieId,
                                      ),
                                    ),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Can't book")),
                                );
                              }
                            }
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                          ),
                          child: Text(
                            "Edit",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      SizedBox(
                        width: 300,
                        height: 45,
                        child: FilledButton(
                          onPressed: () async {
                            if (formkey.currentState!.validate()) {
                              await prov.DeleteProvider(
                                bookingId: currentmovie.bookingId!,
                              );
                              if (prov.responsemodel!.status) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Details(
                                      movie: prov.getmodel!.movies.firstWhere(
                                        (element) => element.id == movieId,
                                      ),
                                    ),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Can't Delete")),
                                );
                              }
                            }
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              129,
                              0,
                              0,
                            ),
                          ),
                          child: Text(
                            "Delete",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
