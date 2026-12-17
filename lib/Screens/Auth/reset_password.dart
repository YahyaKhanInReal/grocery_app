import 'package:flutter/material.dart';
import 'package:grocery_app/Screens/Auth/signup_screen.dart';
import 'package:grocery_app/Screens/Home/bottom_bar.dart';
import 'package:grocery_app/Screens/Home/home_screen.dart';
import 'package:grocery_app/Services/authService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/Widgets/custom_input_field.dart';

class ResetScreen extends StatefulWidget {
  const ResetScreen({super.key});

  @override
  State<ResetScreen> createState() => _ResetScreenState();
}

class _ResetScreenState extends State<ResetScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 120),
            Align(
              alignment: Alignment.center,
              child: Image.asset(AppAssets.carrotImage, width: 47, height: 55),
            ),
            SizedBox(height: 90),
            Text(
              "Reset",
              style: TextStyle(
                color: isDark ? Colors.white : AppColors.darkColor,
                fontSize: 26,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: 10,),
            Text(
              "Enter your email",
              style: TextStyle(
                color: AppColors.greyColor,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 30,),
            Text("Email",style: TextStyle(
              color: isDark ? Colors.white : AppColors.greyColor,
              fontWeight: FontWeight.w900,
              fontSize: 16,
            ),),
            CustomInputField(
              controller: emailController,
              hintText: "Enter your Email",),
            SizedBox(height: 30,),
            isLoading ? Center(child: CircularProgressIndicator(),) :
            Align(
                alignment: Alignment.center,
                child: CustomButton("Reset Password", () async {
                  try{
                    setState(() {
                      isLoading = true ;
                    });
                    await AuthService().resetPassword(
                        email: emailController.text,
                  ).then((val){
                    showDialog(context: context, builder: (BuildContext context){
                      return AlertDialog(
                        title: Text("Reset Successful"),
                        content: Text("Password Reset Link has been sent to you email"),
                        actions: [
                          TextButton(onPressed: (){
                            Navigator.pop(context);
                            Navigator.pop(context);
                            setState(() {
                              isLoading = false;
                            });
                          }, child: Text("Ok"))
                        ],
                      );
                    });
                    });
                  }catch(e){
                    setState(() {
                      isLoading = false;
                    });
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(e.toString())));
                  }

                })),
            SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
}
