import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:grocery_app/model/categoryModel.dart';
import '../model/userModel.dart';

class UserService {
  String userCollection = "users";
  //Create User
  Future createUser(UserModel model) async {
    return  FirebaseFirestore.instance
        .collection(userCollection)
        .doc(model.docId)
        .set(model.toJson());

  }
  //Update User

  Future updateUser(UserModel model) async {
    return await FirebaseFirestore.instance
        .collection(userCollection)
        .doc(model.docId)
        .update({
      "userName": model.userName,
      "userEmail": model.userEmail,
    });
  }
  
  
  //Delete User
  Future deleteUser(String userID) async {
    return await FirebaseFirestore.instance
        .collection(userCollection)
        .doc(userID)
        .delete();
  }

 ///Get userBy Id
  Stream<UserModel> getUserById(String userID) {
    return FirebaseFirestore.instance
        .collection(userCollection)
        .doc(userID)
        .snapshots()
        .map((userJson) => UserModel.fromJson(userJson.data()!));
  }
}
