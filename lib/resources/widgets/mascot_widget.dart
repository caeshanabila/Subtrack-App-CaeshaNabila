import 'package:flutter/material.dart';

class MascotWidget extends StatefulWidget {
  final double size;

  const MascotWidget({super.key, this.size = 120});

  @override
  State<MascotWidget> createState() => _MascotWidgetState();
}

class _MascotWidgetState extends State<MascotWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,

      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    animation = Tween<double>(
      begin: 0,

      end: 8,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;

    return AnimatedBuilder(
      animation: animation,

      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -animation.value),

          child: SizedBox(
            width: size,

            height: size,

            child: Stack(
              alignment: Alignment.center,

              children: [
                Container(
                  width: size,

                  height: size,

                  decoration: const BoxDecoration(
                    color: Color(0xFFEFF6FF),

                    shape: BoxShape.circle,
                  ),
                ),

                Container(
                  width: size * .65,

                  height: size * .65,

                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB),

                    borderRadius: BorderRadius.circular(35),
                  ),

                  child: Stack(
                    alignment: Alignment.center,

                    children: [
                      Positioned(
                        top: size * .18,

                        left: size * .18,

                        child: eye(size),
                      ),

                      Positioned(
                        top: size * .18,

                        right: size * .18,

                        child: eye(size),
                      ),

                      Positioned(
                        bottom: size * .18,

                        child: Container(
                          width: size * .22,

                          height: size * .08,

                          decoration: BoxDecoration(
                            color: Colors.white,

                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  bottom: 0,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,

                      vertical: 5,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: const Text(
                      "Tracky",

                      style: TextStyle(
                        fontWeight: FontWeight.w800,

                        color: Color(0xFF183B56),

                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget eye(double size) {
    return Container(
      width: size * .08,

      height: size * .08,

      decoration: const BoxDecoration(
        color: Colors.white,

        shape: BoxShape.circle,
      ),
    );
  }
}
