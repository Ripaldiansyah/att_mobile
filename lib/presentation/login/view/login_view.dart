import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hyper_ui/core.dart' hide GetHelper;

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return SafeArea(
      child: Scaffold(
        // appBar: AppBar(
        //   title: const Text("Login"),
        //   actions: const [],
        // ),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 60.0,
                  left: 16.0,
                  right: 16.0,
                  bottom: 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Login disini",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24.0,
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 12.0,
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width / 2,
                      child: Text(
                        "Catat kehadiranmu dengan mudah melalui aplikasi ini.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 32.0,
                    ),
                    Form(
                      key: controller.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          QTextField(
                            label: "ID Karyawan",
                            validator: Validator.required,
                            prefixIcon: Icons.people,
                            value: null,
                            onChanged: (value) {
                              controller.employeeId.value = value;
                            },
                          ),
                          QTextField(
                            label: "Password",
                            obscure: true,
                            validator: Validator.required,
                            prefixIcon: Icons.key,
                            suffixIcon: Icons.password,
                            value: null,
                            onChanged: (value) {
                              controller.password.value = value;
                            },
                          ),
                          QButton(
                              label: "Login",
                              onPressed: () => controller.login()),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
