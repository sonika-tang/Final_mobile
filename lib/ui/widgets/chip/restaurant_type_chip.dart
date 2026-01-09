// Widget to disaply a restaurant type chip
import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  final String name;

  const RestaurantTypeChip({super.key, required this.name});

  Color _getColorByType(String typeName) {
    switch (typeName.toLowerCase()) {
      case 'khmer':
        return const Color.fromARGB(255, 58, 206, 193);
      case 'french':
        return Colors.blue;
      case 'italian':
        return const Color.fromARGB(255, 50, 190, 22);
      case 'mexican':
        return const Color.fromARGB(171, 187, 59, 27);
      case 'streetfood':
        return const Color.fromARGB(255, 243, 212, 33);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(name.toUpperCase()),
      backgroundColor: _getColorByType(name),
      labelStyle: const TextStyle(color: Colors.white),
    );
  }
}