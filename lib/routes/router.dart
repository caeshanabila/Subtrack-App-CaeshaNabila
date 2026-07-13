import '/resources/pages/not_found_page.dart';
import '/resources/pages/home_page.dart';
import 'package:nylo_framework/nylo_framework.dart';
import '/resources/pages/login_page.dart';
import '/resources/pages/register_page.dart';
import '/resources/pages/add_subscription_page.dart';
import '/resources/pages/subscription_detail_page.dart';
import '/resources/pages/edit_subscription_page.dart';
import '/resources/pages/profile_page.dart';
import '/resources/pages/calendar_page.dart';

appRouter() => nyRoutes((router) {
  router.add(LoginPage.path).initialRoute();

  router.add(RegisterPage.path);

  router.add(HomePage.path);

  router.add(AddSubscriptionPage.path);

  router.add(NotFoundPage.path).unknownRoute();

  router.add(SubscriptionDetailPage.path);

  router.add(EditSubscriptionPage.path);

  router.add(ProfilePage.path);

  router.add(CalendarPage.path);
});
