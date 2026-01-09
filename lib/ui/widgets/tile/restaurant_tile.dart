import 'package:final_exam/models/restaurant_type.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestaurantTile extends StatelessWidget {
  final String name;
  final String address;
  final RestaurantType type;
  final double averageRate;
  final VoidCallback onTap;

  const RestaurantTile({
    super.key,
    required this.onTap,
    required this.name,
    required this.address,
    required this.type,
    required this.averageRate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        tileColor: Colors.grey.shade100,
        onTap: onTap,
        title: Text(name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                StarsChip(rate: averageRate.toStringAsFixed(1)),
                const SizedBox(width: 8),
                RestaurantTypeChip(name: type.name),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
