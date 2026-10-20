import 'dart:convert';
class CategoryModel {
  final String? docId;
  final String? categoryImage;
  final String? categoryName;
  final bool? stock;
  final int? createdAt;

  CategoryModel({
    this.docId,
    this.categoryImage,
    this.categoryName,
    this.createdAt,
    this.stock
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    docId: json["docId"],
    categoryImage: json["categoryImage"],
    categoryName: json["categoryName"],
    createdAt: json["createdAt"],
    stock: json["stock"],
  );

  Map<String, dynamic> toJson(String categoryId) => {
    "docId": categoryId ,
    "categoryImage": categoryImage,
    "categoryName": categoryName,
    "stock": stock,
    "createdAt": createdAt,
  };
}
