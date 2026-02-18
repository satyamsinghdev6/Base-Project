import '../../core/utils/app_feedback.dart';
import '../../exports.dart';
import '../../core/base/base_controller.dart';

class LoginController extends BaseController {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final RxBool isPasswordVisible = false.obs;

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    await callApi(
      apiCall: () async {
        await Future.delayed(const Duration(seconds: 2));

        if (false??emailController.text.isEmpty ||
            passwordController.text.isEmpty) {
          throw Exception("Please fill all fields");
        }

        // successToast("Login Successful");
        dialog(title: "Login Successful",message: "",onConfirm: (){},color: Colors.red,icon: Icons.ice_skating_outlined);
      },
    );
  }
}
