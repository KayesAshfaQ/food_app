import 'package:flutter/material.dart';

class FoodItemCard extends StatelessWidget {
  final String title;
  final String description;
  final double price;

  const FoodItemCard({
    super.key,
    this.title = 'Basmati Kacchi Biryani',
    this.description = 'Served with Borhani',
    this.price = 450.0,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                color: Colors.orange[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.fastfood,
                size: 40,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(description, style: TextStyle(color: Colors.grey)),
                SizedBox(height: 8),
                Text(
                  '৳ ${price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Colors.deepOrange,
                  ),
                ),
              ],
            ),
            IconButton(
              icon: const Icon(
                Icons.add_circle,
                color: Colors.deepOrange,
                size: 32,
              ),
              onPressed: () {
                // show snackbar confirming item added to cart
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Added to cart!'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
