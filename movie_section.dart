import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../components/components.dart';
import '../models/models.dart';
import '../constants.dart';

class MovieSection extends StatelessWidget {
  final List<Movie> movies;
  final TicketManager ticketManager;
  final BookingManager bookingManager;

  const MovieSection({
    super.key,
    required this.movies,
    required this.ticketManager,
    required this.bookingManager,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 16.0, bottom: 8.0),
            child: Text(
              'Now Showing',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 230,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              itemBuilder: (context, index) {
                return SizedBox(
                    width: 300,
                    child: MovieLandscapeCard(
                      movie: movies[index],
                      onTap: () {
                        context.go(
                            '/${CinemaTab.home.value}/movie/${movies[index].id}');
                      },
                    ));
              },
            ),
          ),
        ],
      ),
    );
  }
}
