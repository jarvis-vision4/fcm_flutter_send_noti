import 'package:flutter/material.dart';
class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key,required this.productId});
  final String? productId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Product Details: $productId'),
      ),
    );
  }
}
