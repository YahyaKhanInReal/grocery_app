import 'package:flutter/material.dart';
import 'package:grocery_app/Screens/Auth/reset_password.dart';
import 'package:grocery_app/Screens/Auth/signup_screen.dart';
import 'package:grocery_app/Screens/Home/bottom_bar.dart';
import 'package:grocery_app/Screens/Home/home_screen.dart';
import 'package:grocery_app/Services/authService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/Widgets/custom_input_field.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';

import '../../Providers/user_provider.dart';
import '../../Services/userService.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
              "Login",
              style: TextStyle(
                color: isDark ? Colors.white : AppColors.darkColor,
                fontSize: 26,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: 10,),
            Text(
              "Enter your email and password",
              style: TextStyle(
                color: AppColors.greyColor,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 30,),
            Text("Email",style: TextStyle(
              color: isDark ? Colors.white :  AppColors.greyColor,
              fontWeight: FontWeight.w900,
              fontSize: 16,
            ),),
            CustomInputField(
              controller: emailController,
              hintText: "Enter your Email",),
            SizedBox(height: 30,),
            Text("Password",style: TextStyle(
              color: isDark ? Colors.white :  AppColors.greyColor,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),),
            CustomInputField(
              controller: passwordController,
              hintText: "Enter your Password",
              suffixIcon: Icon(Icons.visibility_off),
            ),
            SizedBox(height: 15,),
            Align(
                alignment: AlignmentGeometry.centerEnd,
                child: InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ResetScreen()));
                    },
                    child: Text("Forgot Password?"))),
            SizedBox(height: 20,),
            isLoading ? Center(child: CircularProgressIndicator(),) :
            Align(
                alignment: Alignment.center,
                child: CustomButton("Login",
                   () async {
                    try {
                      setState(() {
                        isLoading = true;
                      });

                      final val = await AuthService().loginUser(
                        email: emailController.text.trim(),
                        password: passwordController.text.toString(),
                      );

                      if (!val.emailVerified) {
                        setState(() {
                          isLoading = false;
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please verify your email"),
                          ),
                        );

                        return;
                      }

                      // Get or create the Firestore user document
                      final user = await UserService().getOrCreateUser(
                        userID: val.uid,
                        email: val.email,
                      );

                      // Save user information in Provider
                      if (!mounted) return;

                      context.read<UserProvider>().setUser(user);

                      setState(() {
                        isLoading = false;
                      });

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BottomBarScreen(),
                        ),
                      );

                    } catch (e) {
                      if (!mounted) return;

                      setState(() {
                        isLoading = false;
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())),
                      );
                    }
                  },)),

                  SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?",style: TextStyle(
                  color: isDark ? Colors.white :  AppColors.darkColor,
                  fontWeight: FontWeight.w900
                ),),
                TextButton(
                  onPressed: () {
                    Navigator.push(context,
                    MaterialPageRoute(builder: (context)=> SignupScreen())
                    );
                  },
                  child: Text(
                    "Signup",
                    style: TextStyle(color: AppColors.primaryColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
