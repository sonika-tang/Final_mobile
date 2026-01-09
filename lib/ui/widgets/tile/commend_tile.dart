import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class CommendTile extends StatelessWidget {
  final RestaurantComment comment;

  const CommendTile({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(comment.feedback, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 8),
            Spacer(),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 8),
                Text(
                  '${comment.stars}/5',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
