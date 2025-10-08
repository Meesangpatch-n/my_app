import 'package:flutter/material.dart';
import '../services/product_service.dart';

class ProductFormScreen extends StatefulWidget {
  final Map<String, dynamic>? product;
  final bool isEdit;

  const ProductFormScreen({super.key, this.product, required this.isEdit});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String name;
  late String description;
  late double price;

  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
      name = widget.product!["name"];
      description = widget.product!["description"];
      price = widget.product!["price"].toDouble();
    } else {
      name = "";
      description = "";
      price = 0;
    }
  }

  void saveProduct() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final product = {
        "name": name,
        "description": description,
        "price": price,
      };
      try {
        if (widget.isEdit) {
          await ProductService.updateProduct(widget.product!["id"], product);
        } else {
          await ProductService.createProduct(product);
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.isEdit
                ? "แก้ไขสินค้าสำเร็จ"
                : "เพิ่มสินค้าสำเร็จ"),
            backgroundColor:
                widget.isEdit ? Colors.blue : Colors.green,
          ),
        );
        Navigator.pop(context, true); // ส่งค่า true กลับไป
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('เกิดข้อผิดพลาด'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? "Edit Product" : "Create Product"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  TextFormField(
                    initialValue: name,
                    decoration: const InputDecoration(
                      labelText: "Name",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.label),
                    ),
                    validator: (val) =>
                        val!.isEmpty ? "Enter product name" : null,
                    onSaved: (val) => name = val!,
                  ),
                  const SizedBox(height: 15),
                  TextFormField(
                    initialValue: description,
                    decoration: const InputDecoration(
                      labelText: "Description",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description),
                    ),
                    validator: (val) =>
                        val!.isEmpty ? "Enter description" : null,
                    onSaved: (val) => description = val!,
                  ),
                  const SizedBox(height: 15),
                  TextFormField(
                    initialValue: price != 0 ? price.toString() : '',
                    decoration: const InputDecoration(
                      labelText: "Price",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (val) =>
                        val!.isEmpty ? "Enter price" : null,
                    onSaved: (val) => price = double.parse(val!),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: saveProduct,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      widget.isEdit ? "Update" : "Create",
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
