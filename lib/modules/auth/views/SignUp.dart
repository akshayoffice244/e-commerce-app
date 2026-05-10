import 'package:e_store/modules/auth/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SignupView extends GetView<AuthController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign Up"),),
      body: Row(
        children: [
          Expanded(child: Column(
            children: [
              Expanded(child: Column(
                //  mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  SizedBox(height: 30,),
                  Text("Email"),
                  TextField(
                    decoration: InputDecoration(
                      counterText: "",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      hintText: "akshay@gmail.com",
                      hintStyle: TextStyle(
                        //  fontFamily: AppStrings.poppinsFont,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xffC0C0C8),
                      ),


                    ),
                  ),
                  SizedBox(height: 20,),
                  Text("Password"),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      counterText: "",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      hintText: "Password",
                      hintStyle: TextStyle(
                        //  fontFamily: AppStrings.poppinsFont,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xffC0C0C8),
                      ),


                    ),
                  ),
                  SizedBox(height: 40,),
                  FilledButton(onPressed: (){}, child: Text("Sign Up")),
                  FilledButton(onPressed: (){}, child: Text("Login")),
                  FilledButton(onPressed: (){}, child: Text("Skip to See Products")),

                ],
              ))
            ],
          ))
        ],
      ),
    );
  }
}
