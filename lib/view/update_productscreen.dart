import 'package:flutter/material.dart';
import 'package:luminar_api/controller/add_productcontroller.dart';
import 'package:luminar_api/controller/home_controller.dart';
import 'package:luminar_api/model/product_models.dart';
import 'package:provider/provider.dart';

class UpdateProductScreen extends StatefulWidget {
  const UpdateProductScreen({super.key, required this.products});
  final ProductModel products;

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      context
          .read<AddProductController>()
          .update(
            name: _nameController.text,
            price: int.parse(_priceController.text),
            description: _descriptionController.text,
            stock: int.parse(_stockController.text),
            category: _categoryController.text,
            productid: widget.products.id.toString(),
          )
          .then((value) {
            Navigator.pop(context);
            context.read<HomeController>().fetchmyproduct();
          });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Product added successfully!')));

      // Clear the form
      _formKey.currentState!.reset();
      _nameController.clear();
      _descriptionController.clear();
      _priceController.clear();
      _stockController.clear();
      _categoryController.clear();
    }
  }

  @override
  void initState() {
    _nameController.text = widget.products.name ?? "";
    _descriptionController.text = widget.products.description ?? "";
    _priceController.text = widget.products.price.toString();
    _stockController.text = widget.products.stock.toString();
    _categoryController.text = widget.products.category ?? "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Product')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Name
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Name'),
                maxLength: 100,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Name is required';
                  }
                  if (value.length < 1 || value.length > 100) {
                    return 'Name must be 1 to 100 characters';
                  }
                  return null;
                },
              ),

              // Description
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: 'Description'),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Description is required';
                  }
                  return null;
                },
              ),

              // Price
              TextFormField(
                controller: _priceController,
                decoration: InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Price is required';
                  }
                  final price = double.tryParse(value);
                  if (price == null || price < 0) {
                    return 'Enter a valid price';
                  }
                  return null;
                },
              ),

              // Stock
              TextFormField(
                controller: _stockController,
                decoration: InputDecoration(labelText: 'Stock'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Stock is required';
                  }
                  final stock = int.tryParse(value);
                  if (stock == null || stock < 0 || stock > 2147483647) {
                    return 'Stock must be between 0 and 2147483647';
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: _categoryController,
                decoration: InputDecoration(labelText: 'Category'),
                maxLength: 50,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Category is required';
                  }
                  if (value.length < 1 || value.length > 50) {
                    return 'Category must be 1 to 50 characters';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: _submitForm,
                child: Text('Add Product'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
