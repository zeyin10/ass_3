import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import 'ticket_control.dart';

class ShowtimeDetails extends StatefulWidget {
  final Showtime showtime;
  final TicketManager ticketManager;
  final void Function() quantityUpdated;

  const ShowtimeDetails({
    Key? key,
    required this.showtime,
    required this.ticketManager,
    required this.quantityUpdated,
  }) : super(key: key);

  @override
  State<ShowtimeDetails> createState() => _ShowtimeDetailsState();
}

class _ShowtimeDetailsState extends State<ShowtimeDetails> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context)
        .textTheme
        .apply(displayColor: Theme.of(context).colorScheme.onSurface);
    final colorTheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${widget.showtime.time} — ${widget.showtime.format}',
                  style: textTheme.headlineMedium),
              const SizedBox(height: 16.0),
              _topPickedBadge(colorTheme),
              const SizedBox(height: 16.0),
              Text(
                  '${widget.showtime.format} experience with premium recliner seating, Dolby Atmos sound, and an unforgettable big-screen atmosphere.'),
              const SizedBox(height: 16.0),
              _showtimeImage(widget.showtime.imageUrl),
              const SizedBox(height: 16.0),
              _addToCartControl(widget.showtime),
            ],
          ),
        ],
      ),
    );
  }

  Widget _topPickedBadge(ColorScheme colorTheme) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
          padding: const EdgeInsets.all(4.0),
          color: colorTheme.onPrimary,
          child: const Text('#1 Most Booked')),
    );
  }

  Widget _showtimeImage(String imageUrl) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _addToCartControl(Showtime showtime) {
    return TicketControl(
      addToCart: (number) {
        const uuid = Uuid();
        final uniqueId = uuid.v4();
        final ticketItem = TicketItem(
          id: uniqueId,
          movieTitle: showtime.time,
          price: showtime.price,
          quantity: number,
        );
        setState(() {
          widget.ticketManager.addItem(ticketItem);
          widget.quantityUpdated();
        });
        Navigator.pop(context);
      },
    );
  }
}
