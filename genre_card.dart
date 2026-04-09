import 'package:flutter/material.dart';
import '../models/models.dart';

class GenreCard extends StatelessWidget {
  final MovieGenre genre;

  const GenreCard({
    super.key,
    required this.genre,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context)
        .textTheme
        .apply(displayColor: Theme.of(context).colorScheme.onSurface);

    return Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(8.0)),
                child: Image.asset(genre.imageUrl),
              ),
            ],
          ),
          ListTile(
              title: Text(genre.name, style: textTheme.titleSmall),
              subtitle: Text('${genre.numberOfMovies} movies',
                  style: textTheme.bodySmall)),
        ],
      ),
    );
  }
}
