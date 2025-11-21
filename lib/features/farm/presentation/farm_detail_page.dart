import 'package:flutter/material.dart';
import '../domain/farm.dart';

class FarmDetailPage extends StatelessWidget {
  final Farm farm;

  const FarmDetailPage({super.key, required this.farm});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(farm.farmName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ID: ${farm.id}'),
            const SizedBox(height: 8),
            Text('Owner: ${farm.ownerName}'),
            const SizedBox(height: 8),
            Text('Location: ${farm.location}'),
            const SizedBox(height: 8),
            Text('Partner: ${farm.isPartner ? "Yes" : "No"}'),
          ],
        ),
      ),
    );
  }
}
