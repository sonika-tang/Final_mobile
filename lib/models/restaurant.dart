import 'restaurant_type.dart';
import 'restaurant_comment.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments;
 
  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    List<RestaurantComment>? comments,
  }) : comments = comments ?? [];

  double get averageRate {
    if (comments.isEmpty) return 0;
    double sum = comments.fold(0, (prev, comment) => prev + comment.stars);
    return sum / comments.length;
  }

  void addComment(RestaurantComment comment) {
    comments.add(comment);
  }
}