import 'package:flutter/material.dart';
import 'package:grocery_app/Screens/Auth/login_screen.dart';
import 'package:grocery_app/Services/authService.dart';
import 'package:grocery_app/Services/userService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/Widgets/custom_input_field.dart';
import 'package:grocery_app/model/userModel.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 100,),
              Align(
                  alignment: Alignment.center,
                  child: Image.asset(AppAssets.carrotImage , width: 47 , height: 55,)),
              SizedBox(height: 60,),
              Text("Sign Up",style: TextStyle(
                color: isDark ? Colors.white : AppColors.darkColor,
                fontWeight: FontWeight.w900,
                fontSize: 26,
              ),),
              SizedBox(height: 10,),
              Text("Enter your Credentials to continue",style: TextStyle(
                color: AppColors.greyColor,
                fontSize: 16
              ),),
              SizedBox(height: 25,),
              Text("Username",style: TextStyle(
                color: isDark ? Colors.white : AppColors.greyColor,
                fontSize: 16,
                fontWeight: FontWeight.w900
              ),),
              CustomInputField(
                  controller: nameController,
                  hintText: "Name"),
              SizedBox(height: 30,),
              Text("Email",style: TextStyle(
                  color: isDark ? Colors.white : AppColors.greyColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w900
              ),),
              CustomInputField(
                controller: emailController,
                hintText: "Email",suffixIcon: Icon(
                  Icons.check,
                color: AppColors.primaryColor,
              ),),
              SizedBox(height: 30,),
              Text("Password",style: TextStyle(
                  color: isDark ? Colors.white : AppColors.greyColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w900
              ),),
              CustomInputField(
                controller: passwordController,
                hintText: "password",suffixIcon: Icon(
                Icons.visibility_off_outlined
              ),),
              SizedBox(height: 10,),
              Row(
                children: [
                  Text("By Continuing you agree to our",style: TextStyle(
                    color: isDark ? Colors.white : AppColors.greyColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500
                  ),),
                  TextButton(onPressed: (){}, child: Text("Terms of Service",style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500
                  ),)),
                ],
              ),
              Row(
                children: [
                  Text("and",style: TextStyle(
                      color: isDark ? Colors.white : AppColors.greyColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500
                  ),),
                  TextButton(onPressed: (){}, child: Text("Privacy Policy" , style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500
                  ),))
                ],
              ),
              SizedBox(height: 20,),
              isLoading ? Center(child: CircularProgressIndicator(),)
             : Align(
                  alignment: Alignment.center,
                  child: CustomButton("Sign Up", ()async{
                    if(nameController.text.isEmpty){
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(
                          content: Text("Please enter your name")));
                      return;
                    }
                    if(emailController.text.isEmpty){
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(
                          content: Text("Please enter your email")));
                      return;
                    }
                    if(passwordController.text.isEmpty){
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(
                          content: Text("Please enter your password")));
                      return;
                    }
                    if(passwordController.text.length < 8){
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(
                          content: Text("Password must be atleast 8 characters")));
                      return;
                    }
                    try{
                      setState(() {
                        isLoading = true ;
                      });
                      await AuthService().registerUser(
                          email: emailController.text,
                          password: passwordController.text)
                      .then((value)async{
                        await UserService().createUser(
                          UserModel(
                            docId: value.uid.toString(),
                            userName: nameController.text,
                            userEmail: emailController.text,
                            userPassword: passwordController.text,
                            createdAt: DateTime.now().millisecondsSinceEpoch.toString()
                          )
                        ).then((val){
                          setState(() {
                            isLoading = false;
                          });
                          showDialog(context: context, builder: (BuildContext context){
                            return AlertDialog(
                              title: Text("Registration"),
                              content: Text("Register Successfully"),
                              actions: [
                                TextButton(onPressed: (){
                                  setState(() {
                                    isLoading = false;
                                  });
                                  Navigator.push(context,MaterialPageRoute(builder: (context) => LoginScreen()));
                                }, child: Text("Back to Login"))
                              ],
                            );
                          });
                        });
                      });
                    }catch(e){
                      setState(() {
                        isLoading = false ;
                      });
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  })),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?",style: TextStyle(
                    color: isDark ? Colors.white : AppColors.darkColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 14
                  ),),
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder:(context) => LoginScreen()));
                  }, child: Text("Login",style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 14
                  ),))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
