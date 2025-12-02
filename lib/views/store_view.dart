import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mystore/controllers/store_controller.dart';
import 'package:mystore/views/product_detail.dart';

class StoreView extends StatefulWidget {
  const StoreView({super.key});

  @override
  State<StoreView> createState() => _StoreViewState();
}

class _StoreViewState extends State<StoreView> {
  final StoreController storeController = Get.put(StoreController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(() {
              return GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                        ProductDetail(product: storeController.products[index]),
                      );
                    },
                    child: Column(
                      children: [
                        CachedNetworkImage(
                          imageUrl: storeController.products[index].image,
                          width: 100,
                        ),
                        Text(
                          storeController.products[index].title,
                          softWrap: true,
                        ),
                        Text(storeController.products[index].price.toString()),
                      ],
                    ),
                  );
                },
                itemCount: storeController.products.length,
              );
            }),
          ],
        ),
      ),
    );
  }
}
