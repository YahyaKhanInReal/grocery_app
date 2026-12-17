import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/model/userModel.dart';

class UserProvider extends ChangeNotifier{
  UserModel _userModel = UserModel();

  void setUser(UserModel model){
    _userModel = model;
    notifyListeners();
  }

  UserModel getUser () => _userModel;
}