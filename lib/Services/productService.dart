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
  Future markStockProduct(String productId, bool productStock) async {
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(productId)
        .update({"productStock": productStock});
  }

  //GetAll Product
  Stream<List<ProductModel>> getAllProduct() {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .snapshots()
        .map(
          (productList) => productList.docs
              .map((productJson) => ProductModel.fromJson(productJson.data()))
              .toList(),
        );
  }

  //Get AllExclusive Product
  Stream<List<ProductModel>> getAllExclusiveProduct() {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("exclusiveOffer",isEqualTo: true)
        .snapshots()
        .map(
          (productList) => productList.docs
          .map((productJson) => ProductModel.fromJson(productJson.data()))
          .toList(),
    );
  }

  //Search Product
  Stream<List<ProductModel>> searchProduct(String productName) {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .snapshots()
        .map(
          (productList) => productList.docs
          .map((productJson) => ProductModel.fromJson(productJson.data()))
          .where((product) => product.productName!.toLowerCase()
          .contains(productName.toLowerCase()))
          .toList(),
    );
  }

  //MarkStock Exclusive Product
  Future markExclusiveProduct(String docId, bool value) async {
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(docId)
        .update({"exclusiveOffer": value});
  }

  //Get AllBestSelling Product
  Stream<List<ProductModel>> getAllBestSellingProduct() {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("bestSelling",isEqualTo: true)
        .snapshots()
        .map(
          (productList) => productList.docs
          .map((productJson) => ProductModel.fromJson(productJson.data()))
          .toList(),
    );
  }

  //MarkStock Exclusive Product
  Future markBestSellingProduct(String docId, bool value) async {
    return await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(docId)
        .update({"bestSelling": value});
  }

  //InStock Product
  Stream<List<ProductModel>> getInStockProduct() {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("productStock", isEqualTo: true)
        .snapshots()
        .map(
          (productList) => productList.docs
              .map((productJson) => ProductModel.fromJson(productJson.data()))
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
              .map((productJson) => ProductModel.fromJson(productJson.data()))
              .toList(),
        );
  }

  //Get productBy ProductID
  Stream<List<ProductModel>> getProductByCategoryId(String categoryId) {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("categoryId", isEqualTo: categoryId)
        .snapshots()
        .map(
          (productList) => productList.docs
              .map((productJson) => ProductModel.fromJson(productJson.data()))
              .toList(),
        );
  }

  //Get MyCart Products
  Stream<List<ProductModel>> getMyCartProducts(String userID) {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("cart", arrayContains: userID)
        .snapshots()
        .map(
          (productList) => productList.docs
              .map((productJson) => ProductModel.fromJson(productJson.data()))
              .toList(),
        );
  }

  //Add to cart
  Future getAddToCart({
    required String userID,
    required String productID,
  }) async {
    await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(productID)
        .update({
          "cart": FieldValue.arrayUnion([userID]),
        });
  }

  //Remove from cart
  Future getRemoveFromCart({
    required String userID,
    required String productID,
  }) async {
    await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(productID)
        .update({
          "cart": FieldValue.arrayRemove([userID]),
        });
  }

  //Get MyFavorite Products
  Stream<List<ProductModel>> getMyFavoriteProducts(String userID) {
    return FirebaseFirestore.instance
        .collection(productCollection)
        .where("favorite", arrayContains: userID)
        .snapshots()
        .map(
          (productList) => productList.docs
          .map((productJson) => ProductModel.fromJson(productJson.data()))
          .toList(),
    );
  }

  //Add to Favorite
  Future getAddToFavorite({
    required String userID,
    required String productID,
  }) async {
    await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(productID)
        .update({
      "favorite": FieldValue.arrayUnion([userID]),
    });
  }

  //Remove from Favorite
  Future getRemoveFromFavorite({
    required String userID,
    required String productID,
  }) async {
    await FirebaseFirestore.instance
        .collection(productCollection)
        .doc(productID)
        .update({
      "favorite": FieldValue.arrayRemove([userID]),
    });
  }
}
