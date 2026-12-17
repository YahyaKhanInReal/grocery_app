import 'dart:convert';

class ProductModel {
  final String? docId;
  final List<dynamic>? cart;
  final List<dynamic>? favorite;
  final String? categoryId;
  final String? productImage;
  final String? productName;
  final String? productWeight;
  final double? productPrice;
  final String? productDetails;
  final int? productNutrition;
  final bool? exclusiveOffer;
  final bool? bestSelling;
  final bool? productStock;
  final int? createdAt;

  ProductModel({
    this.docId,
    this.cart,
    this.categoryId,
    this.productImage,
    this.productName,
    this.productWeight,
    this.productPrice,
    this.productDetails,
    this.productNutrition,
    this.productStock,
    this.bestSelling,
    this.exclusiveOffer,
    this.createdAt,
    this.favorite,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    docId: json["docID"],
    exclusiveOffer: json["exclusiveOffer"],
    categoryId: json["categoryId"],
    productImage: json["productImage"],
    productName: json["productName"],
    productWeight: json["productWeight"],
    productPrice: json["productPrice"],
    productDetails: json["productDetails"],
    productNutrition: json["productNutrition"],
    productStock: json["productStock"],
    bestSelling: json["bestSelling"],
    createdAt: json["createdAT"],
    favorite: json["favorite"] == null ? [] : List<dynamic>.from(json["favorite"]!.map((x) => x)),
    cart: json["cart"] == null ? [] : List<dynamic>.from(json["cart"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson(String productId) => {
    "docID": productId,
    "categoryId": categoryId,
    "exclusiveOffer": exclusiveOffer,
    "productImage": productImage,
    "productName": productName,
    "productWeight": productWeight,
    "productPrice": productPrice,
    "productDetails": productDetails,
    "productNutrition": productNutrition,
    "productStock": productStock,
    "bestSelling": bestSelling,
    "favorite": favorite == null ? [] : List<dynamic>.from(favorite!.map((x) => x)),
    "cart": cart == null ? [] : List<dynamic>.from(cart!.map((x) => x)),
    "createdAT": createdAt,
  };
}