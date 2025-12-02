import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:mystore/models/product_model.dart';

class StoreController extends GetxController {
  String url = 'https://fakestoreapi.com/';
  var products = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  fetchProducts() async {
    try {
      var response = await http.get(Uri.parse('${url}products'));
      // print(response.body);
      if (response.statusCode == 200) {
        this.products.value = [];
        var products = jsonDecode(response.body);
        for (var product in products) {
          this.products.add(ProductModel.fromJson(product));
        }
        print(products);
      } else {
        Get.snackbar(
          'Error',
          'Failed to fetch products',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
