import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:grocery_app/model/productModel.dart';

class ProductService {
  String productCollection = "product";
  //Create Product
  Future createProduct(ProductModel model) async {
    DocumentReference docRef = FirebaseFirestore.instance
        .collection(productCollection)
        .doc();
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(docRef.id)
        .set(model.toJson(docRef.id));
  }
  //Update Product

  Future updateProduct(ProductModel model) async {
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(model.docId)
        .update({
      "productName": model.productName,
      "productImage": model.productImage,
      "productPrice": model.productPrice,
      "productWeight": model.productWeight,
      "productStock": model.productStock,
      "productDetails": model.productDetails,
      "productNutrition": model.productNutrition,

    });
  }
  //Delete Product

  Future deleteProduct(String docId) async {
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(docId)
        .delete();
  }

  //MarkStock Product
  Future markStockProduct(String productId , bool productStock) async {
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(productId)
        .update({"productStock":productStock});
  }

  //GetAll Product
  Stream<List<ProductModel>> getAllProduct() {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .snapshots()
        .map(
          (productList) => productList.docs
          .map(
            (productJson) => ProductModel.fromJson(productJson.data()),
      )
          .toList(),
    );
  }
  //InStock Product
  Stream<List<ProductModel>> getInStockProduct() {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("productStock", isEqualTo: true)
        .snapshots()
        .map(
          (productList) => productList.docs
          .map(
            (productJson) => ProductModel.fromJson(productJson.data()),
      )
          .toList(),
    );
  }
  //OutOfStock Product
  Stream<List<ProductModel>> getOutOfStockProduct() {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("productStock", isEqualTo: false)
        .snapshots()
        .map(
          (productList) => productList.docs
          .map(
            (productJson) => ProductModel.fromJson(productJson.data()),
      )
          .toList(),
    );
  }

  //Get productBy CategoryId
  Stream<List<ProductModel>> getProductByCategoryId(String categoryId) {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("categoryId" , isEqualTo: categoryId)
        .snapshots()
        .map(
          (productList) => productList.docs
          .map(
            (productJson) => ProductModel.fromJson(productJson.data()),
      )
          .toList(),
    );
  }
}
