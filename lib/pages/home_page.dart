import 'package:food_app/widgets/food_item_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Premium Kacchi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Popular Today 🔥',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w100),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  FoodItemCard(title: 'Boiled Rice'),
                  FoodItemCard(
                    price: 900,
                    description: 'Delicious and healthy',
                  ),
                  FoodItemCard(
                    title: 'Grilled Chicken',
                    price: 800,
                    description: 'Spicy and flavorful',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
