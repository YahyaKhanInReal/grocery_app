import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/userModel.dart';


class UserService {

  String userCollection = "users";

  ///Create User
  Future createUser(UserModel model)async{
    return await FirebaseFirestore.instance
        .collection(userCollection)
        .doc(model.docId)
        .set(model.toJson());
  }
  ///Update User
  Future updateUser(UserModel model)async{
    return await FirebaseFirestore.instance
        .collection(userCollection)
        .doc(model.docId)
        .update({"userName" : model.userName,
      "userImage" : model.userImage});
  }
  ///Delete User
  Future deleteUser(String userID)async{
    return await FirebaseFirestore.instance
        .collection(userCollection)
        .doc(userID)
        .delete();
  }

  ///Get User By ID
  Future<UserModel> getUserByID(String userID){
    return FirebaseFirestore.instance
        .collection(userCollection)
        .doc(userID)
        .get()
        .then((userJson) => UserModel.fromJson(userJson.data()!));
  }


  Future<UserModel> getOrCreateUser({
    required String userID,
    String? email,
  }) async {
    final docRef = FirebaseFirestore.instance
        .collection(userCollection)
        .doc(userID);

    final snapshot = await docRef.get();

    if (snapshot.exists && snapshot.data() != null) {
      return UserModel.fromJson({
        ...snapshot.data()!,
        "docId": snapshot.id,
      });
    }

    final newUser = UserModel(
      docId: userID,
      userName: email?.split('@').first ?? "User",
      userEmail: email,
      createdAt: DateTime.now().millisecondsSinceEpoch.toString(),
    );

    await docRef.set(newUser.toJson());

    return newUser;
  }

}