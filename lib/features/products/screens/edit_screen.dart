import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskk1/features/products/cubit/products_cubit.dart';

class EditScreen extends StatefulWidget {
  final int productId;
  final String name;
  final String description;
  final double price;

  const EditScreen({
    super.key,
    required this.productId,
    required this.name,
    required this.description,
    required this.price,
  });

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController nameController;
  late TextEditingController descriptionController;
  late TextEditingController priceController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.name);
    descriptionController =
        TextEditingController(text: widget.description);
    priceController =
        TextEditingController(text: widget.price.toString());
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Product')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Price'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                final updatedName = nameController.text;
                final updatedDescription = descriptionController.text;
                final updatedPrice =
                    double.tryParse(priceController.text) ?? 0;

                // هون بتستدعي Cubit
                context.read<ProductsCubit>().updateProduct(
                      widget.productId,
                      updatedName,
                      updatedPrice,
                    );

                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
