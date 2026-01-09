import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantCommentsForm({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int selectedRating = 0;
  final TextEditingController feedbackController = TextEditingController();
  String? errorMessage;

  @override
  void dispose() {
    feedbackController.dispose();
    super.dispose();
  }

  void submitComment() {
    setState(() {
      if (feedbackController.text.isEmpty) {
        errorMessage = 'Feedback must be entered';
        return;
      }
      errorMessage = null;
    });

    if (feedbackController.text.isNotEmpty) {
      final comment = RestaurantComment(
        stars: selectedRating,
        feedback: feedbackController.text,
      );
      widget.restaurant.addComment(comment);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add a Comment', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            const Text('Rating:'),
            const SizedBox(height: 8),
            DropdownButton<int>(
              isExpanded: true,
              value: selectedRating,
              items: List.generate(6, (index) {
                return DropdownMenuItem(value: index, child: Text('$index'));
              }),
              onChanged: (value) {
                setState(() {
                  selectedRating = value ?? 0;
                });
              },
            ),
            const SizedBox(height: 16),
            const Text('Feedback:'),
            const SizedBox(height: 8),
            TextField(
              controller: feedbackController,
              maxLength: 50,
              decoration: InputDecoration(
                label: Text('Enter your feedback...'),
              ),
            ),
            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submitComment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text(
                  'COMMENT',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
