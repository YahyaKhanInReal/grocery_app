import 'dart:convert';

class ProductModel {
  final String? docId;
  final String? categoryId;
  final String? productImage;
  final String? productName;
  final String? productWeight;
  final double? productPrice;
  final String? productDetails;
  final int? productNutrition;
  final bool? productStock;
  final int? createdAt;

  ProductModel({
    this.docId,
    this.categoryId,
    this.productImage,
    this.productName,
    this.productWeight,
    this.productPrice,
    this.productDetails,
    this.productNutrition,
    this.productStock,
    this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    docId: json["docID"],
    categoryId: json["categoryId"],
    productImage: json["productImage"],
    productName: json["productName"],
    productWeight: json["productWeight"],
    productPrice: json["productPrice"],
    productDetails: json["productDetails"],
    productNutrition: json["productNutrition"],
    productStock: json["productStock"],
    createdAt: json["createdAT"],
  );

  Map<String, dynamic> toJson(String productId) => {
    "docID": productId,
    "categoryId": categoryId,
    "productImage": productImage,
    "productName": productName,
    "productWeight": productWeight,
    "productPrice": productPrice,
    "productDetails": productDetails,
    "productNutrition": productNutrition,
    "productStock": productStock,
    "createdAT": createdAt,
  };
}