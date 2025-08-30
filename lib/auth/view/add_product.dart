import 'package:crud/auth/controller/add_product_controller.dart';
import 'package:crud/auth/view/read_product_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final AddProductController controller =  Get.put(AddProductController());
  final isLoading = false.obs;
  final formkey = GlobalKey<FormState>();
  final productNameController = TextEditingController();
  final productCodeController = TextEditingController();
  final productImageController = TextEditingController();
  final unitPriceController = TextEditingController();
  final totalPriceController = TextEditingController();

  void submitProduct(){
    if(formkey.currentState!.validate()){
      controller.AppProduct(
          productName: productNameController.text,
          productCode: productCodeController.text,
          productImage: productImageController.text,
          totalPrice: unitPriceController.text,
          unitPrice: totalPriceController.text
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Add'),),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Form(
          key: formkey,
          child: Column(
            children: [
              TextFormField(
                controller: productNameController,
                decoration: InputDecoration(
                  labelText: "Enter product name",
                  border: const OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 1),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                controller: productCodeController,
                decoration: InputDecoration(
                  labelText: "Enter product code",
                  border: const OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 1),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                controller: unitPriceController,
                decoration: InputDecoration(
                  labelText: "Enter product image",
                  border: const OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 1),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                controller: totalPriceController,
                decoration: InputDecoration(
                  labelText: "Enter unit price",
                  border: const OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 1),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                controller: productImageController,
                decoration: InputDecoration(
                  labelText: "Enter total price",
                  border: const OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 1),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Obx((){
                return ElevatedButton(onPressed: controller.isLoading.value ? null : (){
                  submitProduct();
                },
                    child: Center(child: controller.isLoading.value ? CircularProgressIndicator() : Text('Add Product')));
              })
            ],
          ),
        ),
      )
    );
  }
}
