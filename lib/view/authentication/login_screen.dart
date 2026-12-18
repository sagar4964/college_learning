import 'package:landingpage/constants/app_images.dart';
import 'package:landingpage/view/authentication/forget_password.dart';
import 'package:landingpage/view/authentication/register_screen.dart';
import 'package:landingpage/view/authentication/widgets/social_media_card.dart';
import 'package:landingpage/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool visibility = true;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                "Sign In",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Colors.blue,
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Center(
              child: Text(
                "Welcome Back",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.grey,
                ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: SocialMediaCard(
                    label: "Facebook",
                    imagePath: facebookIcon,
                  ),
                ),
                Expanded(
                  child: SocialMediaCard(imagePath: googleIcon, label: "Google"),
                ),
              ],
            ),

            const Row(
              children: [
                Expanded(
                  child: Divider(color: Colors.grey, thickness: 1, height: 1),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 10.0, right: 10),
                  child: Text("OR"),
                ),
                Expanded(
                  child: Divider(color: Colors.grey, thickness: 1, height: 1),
                ),
              ],
            ),

            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: "abc@gmail.com",
                filled: true,
                fillColor: Colors.grey.shade100,
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),

            const SizedBox(height: 20),
            TextFormField(
              controller: passwordController,
              keyboardType: TextInputType.text,
              obscureText: visibility,
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      visibility = !visibility;
                    });
                  },
                  icon: Icon(
                    visibility == true ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
                hintText: "*******",
                filled: true,
                fillColor: Colors.grey.shade100,
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgetPasswordScreen(),
                      ),
                    );
                  },
                  child: const Text("Forget Password"),
                ),
              ],
            ),

            vm.loading == true
                ? const Center(child: CircularProgressIndicator())
                : SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        final success = await vm.login(
                          emailController.text,
                          passwordController.text,
                        );
                        if (!context.mounted) return;
                        if (success) {
                          // navigate
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(vm.error.toString())),
                          );
                        }
                      },
                      child: const Text("Log In"),
                    ),
                  ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterScreen()),
                );
              },
              child: const Text("Don't have an account? Sign up"),
            ),
          ],
        ),
      ),
    );
  }
}
