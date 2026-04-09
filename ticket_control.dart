import 'package:flutter/material.dart';

class TicketControl extends StatefulWidget {
  final void Function(int) addToCart;
  const TicketControl({required this.addToCart, Key? key}) : super(key: key);

  @override
  State<TicketControl> createState() => _TicketControlState();
}

class _TicketControlState extends State<TicketControl> {
  int _ticketCount = 1;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildMinusButton(),
        _buildTicketCountContainer(colorScheme),
        _buildPlusButton(),
        const Spacer(),
        _buildAddTicketButton(),
      ],
    );
  }

  Widget _buildMinusButton() {
    return IconButton(
      icon: const Icon(Icons.remove),
      onPressed: () {
        setState(() {
          if (_ticketCount > 1) {
            _ticketCount--;
          }
        });
      },
      tooltip: 'Decrease Ticket Count',
    );
  }

  Widget _buildTicketCountContainer(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      color: colorScheme.onPrimary,
      child: Text(_ticketCount.toString()),
    );
  }

  Widget _buildPlusButton() {
    return IconButton(
      icon: const Icon(Icons.add),
      onPressed: () {
        setState(() {
          _ticketCount++;
        });
      },
      tooltip: 'Increase Ticket Count',
    );
  }

  Widget _buildAddTicketButton() {
    return FilledButton(
      onPressed: () {
        widget.addToCart(_ticketCount);
      },
      child: const Text('Add Tickets'),
    );
  }
}
