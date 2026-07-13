import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '/app/services/auth_service.dart';
import '/resources/pages/register_page.dart';
import '/resources/pages/home_page.dart';
import '/config/app_snackbar.dart';

class LoginPage extends StatefulWidget {
  static RouteView path = ("/login", (_) => const LoginPage());

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool loading = false;

  Future<void> login() async {
    final email = emailController.text.trim();

    final password = passwordController.text.trim();

    if (email.isEmpty) {
      AppSnackbar.show(context, "Please enter your email");

      return;
    }

    if (password.isEmpty) {
      AppSnackbar.show(context, "Please enter your password");

      return;
    }

    if (password.length < 6) {
      AppSnackbar.show(context, "Password must be at least 6 characters");

      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await AuthService.login(email: email, password: password);

      if (!mounted) return;

      routeTo(HomePage.path, navigationType: NavigationType.pushReplace);
    } catch (e) {
      if (!mounted) return;

      AppSnackbar.show(context, "Invalid email or password");
    }

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,

      labelStyle: const TextStyle(color: Color(0xFF7B8FA1)),

      filled: true,

      fillColor: Colors.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),

        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),

        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          padding: const EdgeInsets.all(24),

          child: Column(
            children: [
              const SizedBox(height: 120),

              const Text(
                "Welcome to SubTrack",

                style: TextStyle(
                  fontSize: 28,

                  fontWeight: FontWeight.w900,

                  color: Color(0xFF183B56),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Track your subscriptions smarter",

                style: TextStyle(color: Color(0xFF7B8FA1)),
              ),

              const SizedBox(height: 35),

              TextField(
                controller: emailController,

                keyboardType: TextInputType.emailAddress,

                style: const TextStyle(color: Color(0xFF183B56)),

                decoration: inputDecoration("Email"),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: passwordController,

                obscureText: true,

                style: const TextStyle(color: Color(0xFF183B56)),

                decoration: inputDecoration("Password"),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,

                height: 52,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),

                    foregroundColor: Colors.white,

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: loading ? null : login,

                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Login",

                          style: TextStyle(
                            fontSize: 16,

                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 18),

              TextButton(
                onPressed: () {
                  routeTo(RegisterPage.path);
                },

                child: const Text(
                  "Don't have account? Register",

                  style: TextStyle(
                    color: Color(0xFF2563EB),

                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
