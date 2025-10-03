import 'package:flutter/material.dart';
import 'package:food_app/pages/login_page/login_page_controller.dart';
import 'package:get/get.dart';

class LoginPage extends GetView<LoginPageController> {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(LoginPageController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                SizedBox(
                  height: Get.height * 0.25,
                ),
                Text(
                  "Welcome",
                  style: TextStyle(fontSize: 20),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Obx(
                    () => TextFormField(
                      //textAlign: TextAlign.center,
                      //maxLines: 5,
                      //minLines: 3,
                      controller: controller.emailController,
                      autovalidateMode: controller.isFirstTime.value
                          ? AutovalidateMode.always
                          : AutovalidateMode.disabled,
                      validator: (String? text) {
                        if ((!GetUtils.isEmail(text!))) {
                          return "Not valid email address";
                        }
                        return null;
                      },
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        hintText: "Username or email",
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.grey,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.blue,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.red,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Obx(
                    () => TextFormField(
                      //textAlign: TextAlign.center,
                      //maxLines: 5,
                      //minLines: 3,
                      //keyboardType: TextInputType.number,
                      controller: controller.passwordController,
                      obscureText: controller.obscureTextState.value,
                      textInputAction: TextInputAction.done,
                      autovalidateMode: controller.isFirstTime.value
                          ? AutovalidateMode.always
                          : AutovalidateMode.disabled,
                      validator: (String? text) {
                        if (text!.length < 8) {
                          return "password must have 8 character al least";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        hintText: "Password",
                        suffixIcon: IconButton(
                          onPressed: () {
                            controller.changeObscureText();
                          },
                          icon: Icon(controller.obscureTextState.value
                              ? Icons.visibility_off
                              : Icons.visibility),
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.grey,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.blue,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.red,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                    onPressed: () {
                      controller.login();
                    },
                    child: Obx(() => controller.loadingState.value
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text("Login"))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
