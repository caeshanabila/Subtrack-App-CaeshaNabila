import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '/app/services/auth_service.dart';
import '/resources/pages/login_page.dart';

class ProfilePage extends StatefulWidget {
  static RouteView path = ("/profile", (_) => const ProfilePage());

  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool loading = false;

  Future<void> logout() async {
    setState(() {
      loading = true;
    });

    try {
      await AuthService.logout();

      if (!mounted) {
        return;
      }

      routeTo(LoginPage.path, navigationType: NavigationType.pushReplace);
    } catch (e) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }

    if (!mounted) {
      return;
    }

    setState(() {
      loading = false;
    });
  }

  void showLogoutDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text("Logout?"),

          content: const Text("Are you sure you want to logout from SubTrack?"),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);

                logout();
              },

              child: const Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        iconTheme: const IconThemeData(color: Color(0xFF183B56)),

        title: const Text(
          "Profile",

          style: TextStyle(
            color: Color(0xFF183B56),

            fontWeight: FontWeight.w900,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(28),
              ),

              child: Column(
                children: [
                  Container(
                    width: 90,

                    height: 90,

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2563EB), Color(0xFF60A5FA)],
                      ),

                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: const Icon(
                      Icons.person,

                      size: 45,

                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    user?.email ?? "User",

                    style: const TextStyle(
                      fontSize: 18,

                      fontWeight: FontWeight.w900,

                      color: Color(0xFF183B56),
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "SubTrack Member",

                    style: TextStyle(color: Color(0xFF7B8FA1)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            sectionTitle("Account"),

            profileCard(Icons.email_outlined, "Email", user?.email ?? "-"),

            profileCard(
              Icons.verified_user_outlined,

              "Account Status",

              "Active",
            ),

            const SizedBox(height: 20),

            sectionTitle("Settings"),

            profileCard(
              Icons.notifications_none,

              "Notification",

              "Subscription reminder enabled",
            ),

            profileCard(Icons.palette_outlined, "Appearance", "Light Mode"),

            const SizedBox(height: 20),

            sectionTitle("About"),

            profileCard(Icons.info_outline, "About SubTrack", "Version 1.0.0"),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              height: 52,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,

                  foregroundColor: Colors.white,

                  elevation: 0,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                onPressed: loading ? null : showLogoutDialog,

                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Logout",

                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,

      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),

        child: Text(
          title,

          style: const TextStyle(
            fontSize: 18,

            fontWeight: FontWeight.w900,

            color: Color(0xFF183B56),
          ),
        ),
      ),
    );
  }

  Widget profileCard(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2563EB)),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(title, style: const TextStyle(color: Color(0xFF7B8FA1))),

                Text(
                  value,

                  style: const TextStyle(
                    color: Color(0xFF183B56),

                    fontWeight: FontWeight.w700,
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
