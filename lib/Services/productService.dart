import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:grocery_app/model/productModel.dart';

class ProductService {
  String productCollection = "product";
  //Create Category
  Future createProduct(ProductModel model) async {
    DocumentReference docRef = FirebaseFirestore.instance
        .collection(productCollection)
        .doc();
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(docRef.id)
        .set(model.toJson(docRef.id));
  }
  //Update Category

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
  //Delete Category

  Future deleteProduct(String docId) async {
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(docId)
        .delete();
  }

  //MarkStock Category
  Future markStockProduct(ProductModel model) async {
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(model.docId)
        .update({"productStock": model.productStock});
  }

  //GetAll Category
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
  //InStock Category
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
  //OutOfStock Category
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
}
