import 'package:flutter/material.dart';
import 'http_helper.dart';
import 'movie.dart';

void main() => runApp(const MyMovies());

class MyMovies extends StatelessWidget {
  const MyMovies({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Movies',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const MovieList(),
    );
  }
}

class MovieList extends StatefulWidget {
  const MovieList({super.key});

  @override
  State<MovieList> createState() => _MovieListState();
}

class _MovieListState extends State<MovieList> {
  late HttpHelper helper;
  List<Movie>? movies;

  @override
  void initState() {
    helper = HttpHelper();
    fetchMovies();
    super.initState();
  }

  Future fetchMovies() async {
    movies = await helper.getUpcoming();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movies')),
      body: movies == null
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: movies!.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                      'https://image.tmdb.org/t/p/w92${movies![index].posterPath}',
                    ),
                  ),
                  title: Text(movies![index].title),
                  subtitle: Text('Released: ${movies![index].releaseDate} - Vote: ${movies![index].voteAverage}'),
                );
              },
            ),
    );
  }
}