import 'package:nylo_framework/nylo_framework.dart';
import '/resources/themes/color_styles.dart';

class DarkThemeColors extends ColorStyles {
  @override
  GeneralColors get general => const GeneralColors(
    background: Color(0xFF0F172A),
    content: Color(0xFFF8FAFC),
    primaryAccent: Color(0xFF2563EB),
    surface: Color(0xFF1E293B),
    surfaceContent: Color(0xFFF8FAFC),
  );

  @override
  AppBarColors get appBar => const AppBarColors(
    background: Color(0xFF0F172A),
    content: Color(0xFFF8FAFC),
  );

  @override
  BottomTabBarColors get bottomTabBar => const BottomTabBarColors(
    background: Color(0xFF1E293B),
    iconSelected: Color(0xFF2563EB),
    iconUnselected: Color(0xFF94A3B8),
    labelSelected: Color(0xFFF8FAFC),
    labelUnselected: Color(0xFF94A3B8),
  );
}
