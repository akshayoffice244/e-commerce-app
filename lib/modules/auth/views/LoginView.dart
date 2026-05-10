import 'package:e_store/modules/auth/controllers/auth_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.find();
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    //  mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 30),
                      Text("Email"),
                      Obx(
                        () => TextField(
                          controller: authController.emailController.value,
                          decoration: InputDecoration(
                            counterText: "",
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.fromLTRB(
                              16,
                              14,
                              16,
                              14,
                            ),
                            hintText: "akshay@gmail.com",
                            hintStyle: TextStyle(
                              //  fontFamily: AppStrings.poppinsFont,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xffC0C0C8),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text("Password"),
                      Obx(
                        () => TextField(
                          controller: authController.passwordController.value,
                          obscureText: true,
                          onChanged: (string) {
                            print(
                              "password: ${authController.passwordController.value.text}",
                            );
                          },
                          decoration: InputDecoration(
                            counterText: "",
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.fromLTRB(
                              16,
                              14,
                              16,
                              14,
                            ),
                            hintText: "Password",
                            hintStyle: TextStyle(
                              //  fontFamily: AppStrings.poppinsFont,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xffC0C0C8),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 40),

                      FilledButton(
                          onPressed: () async{

                            await authController.login();
                          },
                          child: Text("Login"),
                        ),

                      FilledButton(onPressed: () {}, child: Text("Sign Up")),
                      FilledButton(
                        onPressed: () {},
                        child: Text("Skip to See Products"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
