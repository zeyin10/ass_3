import 'package:flutter/material.dart';
import '../models/models.dart';

class MovieLandscapeCard extends StatefulWidget {
  final Movie movie;
  final Function() onTap;

  const MovieLandscapeCard({
    super.key,
    required this.movie,
    required this.onTap,
  });

  @override
  State<MovieLandscapeCard> createState() => _MovieLandscapeCardState();
}

class _MovieLandscapeCardState extends State<MovieLandscapeCard> {
  bool _isWatchlisted = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context)
        .textTheme
        .apply(displayColor: Theme.of(context).colorScheme.onSurface);
    return Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(8.0)),
            child: AspectRatio(
                aspectRatio: 2,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(widget.movie.posterUrl, fit: BoxFit.cover),
                    Positioned(
                      top: 4.0,
                      right: 4.0,
                      child: IconButton(
                        icon: Icon(_isWatchlisted
                            ? Icons.bookmark
                            : Icons.bookmark_border),
                        iconSize: 30.0,
                        color: Colors.amber[400],
                        onPressed: () {
                          setState(() {
                            _isWatchlisted = !_isWatchlisted;
                          });
                        },
                      ),
                    ),
                  ],
                )),
          ),
          ListTile(
            title: Text(widget.movie.title, style: textTheme.titleSmall),
            subtitle: Text(widget.movie.genres,
                maxLines: 1, style: textTheme.bodySmall),
            onTap: widget.onTap,
          ),
        ],
      ),
    );
  }
}
