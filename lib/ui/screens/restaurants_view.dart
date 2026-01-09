import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/tile/restaurant_tile.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_type.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isCheck = false;

  @override
  Widget build(BuildContext context) {
    // Filter restaurants based on checkbox
    List<Restaurant> filteredRestaurants = isCheck
        ? widget.restaurants
              .where((r) => r.type == RestaurantType.khmer)
              .toList()
        : widget.restaurants;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Checkbox with label
            Row(
              children: [
                Checkbox(
                  value: isCheck,
                  onChanged: (bool? value) {
                    setState(() {
                      isCheck = value ?? false;
                    });
                  },
                ),
                const Text("Only Khmer Restaurant"),
              ],
            ),
            const SizedBox(height: 10),
            // Restaurant list
            Expanded(
              child: filteredRestaurants.isEmpty
                  ? const Center(child: Text('No restaurants found'))
                  : ListView.builder(
                      itemCount: filteredRestaurants.length,
                      itemBuilder: (context, index) {
                        final restaurant = filteredRestaurants[index];
                        return RestaurantTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RestaurantCommentsView(
                                  restaurant: restaurant,
                                ),
                              ),
                            ).then((_) {
                              setState(() {});
                            });
                          },
                          name: restaurant.name,
                          address: restaurant.address,
                          type: restaurant.type,
                          averageRate: restaurant.averageRate,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
