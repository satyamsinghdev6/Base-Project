import 'package:bds/core/widgets/app_form.dart';

import '../../core/widgets/app_text.dart';
import '../../core/widgets/app_textfield.dart';
import '../../exports.dart';
import 'login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 6.wp),
          child: Column(
            children: [

              SizedBox(height: 8.hp),

              FlutterLogo(size: 20.wp),

              SizedBox(height: 4.hp),

              AppText.h1("Welcome Back"),

              SizedBox(height: 1.hp),

              AppText.caption("Login to continue"),

              SizedBox(height: 5.hp),

              AppForm(
                child: Column(
                  children: [

                    AppTextField(
                      controller: controller.emailController,
                      hint: "Email",
                      prefix: const Icon(Icons.email),
                      keyboardType: TextInputType.emailAddress,
                    ),

                    Obx(() => AppTextField(
                      controller:
                      controller.passwordController,
                      hint: "Password",
                      isPassword:
                      !controller.isPasswordVisible.value,
                      prefix: const Icon(Icons.lock),
                      suffix: IconButton(
                        icon: Icon(
                          controller.isPasswordVisible.value
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed:
                        controller.togglePassword,
                      ),
                    )),

                    SizedBox(height: 3.hp),

                    Obx(() => AppButton(
                      text: "Login",
                      isLoading: controller.isLoading,
                      onTap: controller.login,
                    )),

                  ],
                ),
              ),

              SizedBox(height: 5.hp),

              AppText.caption(
                "© 2026  App",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
