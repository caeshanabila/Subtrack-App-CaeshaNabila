import 'package:flutter/material.dart';

import '/resources/widgets/logo_widget.dart';

import 'dart:math';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static MaterialApp app() {
    return MaterialApp(
      home: const SplashScreen(),

      debugShowCheckedModeBanner: false,
    );
  }

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> scale;

  late Animation<double> fade;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,

      duration: const Duration(milliseconds: 1200),
    );

    scale = CurvedAnimation(parent: controller, curve: Curves.easeOutBack);

    fade = CurvedAnimation(parent: controller, curve: Curves.easeIn);

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: Center(
        child: FadeTransition(
          opacity: fade,

          child: ScaleTransition(
            scale: scale,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Container(
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(35),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .06),

                        blurRadius: 20,

                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  child: const Logo(height: 100, width: 100),
                ),

                const SizedBox(height: 25),

                const Text(
                  "SubTrack",

                  style: TextStyle(
                    fontSize: 32,

                    fontWeight: FontWeight.w900,

                    color: Color(0xFF183B56),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Save Less.\nRemember More.",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 15,

                    color: Color(0xFF7B8FA1),

                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 45),

                const AnimatedLoader(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedLoader extends StatefulWidget {
  final double size;

  final Color color;

  const AnimatedLoader({
    super.key,

    this.size = 50,

    this.color = const Color(0xFF2563EB),
  });

  @override
  State<AnimatedLoader> createState() => _AnimatedLoaderState();
}

class _AnimatedLoaderState extends State<AnimatedLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,

      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,

      builder: (context, child) {
        return Transform.rotate(
          angle: controller.value * 2 * pi,

          child: SizedBox(
            width: widget.size,

            height: widget.size,

            child: const Icon(Icons.sync, color: Color(0xFF2563EB), size: 35),
          ),
        );
      },
    );
  }
}
