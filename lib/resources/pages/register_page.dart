import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '/app/services/auth_service.dart';
import '/resources/pages/login_page.dart';
import '/config/app_snackbar.dart';

class RegisterPage extends StatefulWidget {
  static RouteView path = ("/register", (_) => const RegisterPage());

  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool loading = false;

  Future<void> register() async {
    final name = nameController.text.trim();

    final email = emailController.text.trim();

    final password = passwordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      AppSnackbar.show(context, "Please fill all fields");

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
      await AuthService.register(name: name, email: email, password: password);

      if (!mounted) return;

      AppSnackbar.show(context, "Account created successfully");

      Future.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;

        routeTo(LoginPage.path, navigationType: NavigationType.pushReplace);
      });
    } catch (e) {
      if (!mounted) return;

      AppSnackbar.show(context, "This email is already registered");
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
              const SizedBox(height: 70),

              const Text(
                "Create your SubTrack",

                style: TextStyle(
                  fontSize: 28,

                  fontWeight: FontWeight.w900,

                  color: Color(0xFF183B56),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Start managing your subscriptions smarter",

                textAlign: TextAlign.center,

                style: TextStyle(color: Color(0xFF7B8FA1)),
              ),

              const SizedBox(height: 35),

              TextField(
                controller: nameController,

                style: const TextStyle(color: Color(0xFF183B56)),

                decoration: inputDecoration("Full Name"),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: emailController,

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

                  onPressed: loading ? null : register,

                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Create Account",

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
                  routeTo(LoginPage.path);
                },

                child: const Text(
                  "Already have account? Login",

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
