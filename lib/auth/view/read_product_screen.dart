import 'package:crud/auth/controller/read_product_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ReadProductScreen extends StatefulWidget {
  const ReadProductScreen({super.key});

  @override
  State<ReadProductScreen> createState() => _ReadProductScreenState();
}

class _ReadProductScreenState extends State<ReadProductScreen> {
  final ReadProductController controller = Get.put(ReadProductController());

  @override
  void initState() {
    super.initState();
    controller.readProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Center(child: Text("Show Products"),),),

        body:Obx((){
          if(controller.isLoading.value){
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.myProducts.isEmpty) {
            return const Center(child: Text("No products found"));
          }

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 40),
              child: Column(
                  children:List.generate(controller.myProducts.length,(index){
                    return Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              controller.myProducts[index]["Img"]?.isNotEmpty == true
                                  ? Image.network(
                                controller.myProducts[index]["Img"],
                                width: double.infinity,
                                height: 250,
                                fit: BoxFit.cover,
                              ) : SizedBox.shrink(),


                              const SizedBox(height: 10),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(controller.myProducts[index]["ProductName"]?.toString().isNotEmpty == true
                                      ? controller.myProducts[index]["ProductName"]
                                      : ""),
                                  Text(controller.myProducts[index]["ProductCode"]?.toString().isNotEmpty == true
                                      ? controller.myProducts[index]["ProductCode"]
                                      : ""),
                                ],
                              ),

                              const SizedBox(height: 5),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Unit Price : \$${controller.myProducts[index]["UnitPrice"] ?? "0"}"),
                                  Text("Total Price : \$${controller.myProducts[index]["TotalPrice"] ?? "0"}"),
                                ],
                              ),
                              SizedBox(height: 20,),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 40),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ElevatedButton(onPressed: (){},
                                        style: ButtonStyle(
                                            backgroundColor: WidgetStatePropertyAll(Colors.purpleAccent)
                                        ),
                                        child: Text("Update")
                                    ),

                                    ElevatedButton(onPressed: (){},
                                        style: ButtonStyle(
                                          backgroundColor: WidgetStatePropertyAll(Colors.red),
                                        ),
                                        child: Text("Delete")
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    );
                  })
              ),
            ),
          );
        })
    );
  }
}
