import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '/resources/pages/add_subscription_page.dart';
import '/resources/pages/calendar_page.dart';
import '/resources/pages/profile_page.dart';
import '/resources/pages/subscription_detail_page.dart';

import '/app/models/subscription.dart';
import '/app/services/subscription_service.dart';
import '/app/services/reminder_service.dart';

import '/resources/widgets/mascot_widget.dart';

class HomePage extends NyStatefulWidget {
  static RouteView path = ("/home", (_) => HomePage());

  HomePage({super.key}) : super(child: () => _HomePageState());
}

class _HomePageState extends NyPage<HomePage> {
  List<Subscription> subscriptions = [];

  bool loading = true;

  double get totalMonthlySpending {
    double total = 0;

    for (final item in subscriptions) {
      total += item.price ?? 0;
    }

    return total;
  }

  @override
  void initState() {
    super.initState();

    loadSubscriptions();
  }

  Future<void> loadSubscriptions() async {
    try {
      final data = await SubscriptionService.getSubscriptions();

      setState(() {
        subscriptions = data;
      });

      await ReminderService.checkReminder(data);
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget view(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: loadSubscriptions,

          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),

            padding: const EdgeInsets.all(24),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "Hi, Caesha 👋",

                          style: TextStyle(
                            fontSize: 26,

                            fontWeight: FontWeight.w900,

                            color: Color(0xFF183B56),
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          "Track your subscriptions smarter",

                          style: TextStyle(
                            color: Color(0xFF7B8FA1),

                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        // CALENDAR BUTTON
                        InkWell(
                          borderRadius: BorderRadius.circular(15),

                          onTap: () {
                            routeTo(CalendarPage.path);
                          },

                          child: Container(
                            width: 45,

                            height: 45,

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(15),
                            ),

                            child: const Icon(
                              Icons.calendar_month,

                              color: Color(0xFF2563EB),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        // PROFILE BUTTON
                        InkWell(
                          borderRadius: BorderRadius.circular(15),

                          onTap: () {
                            routeTo(ProfilePage.path);
                          },

                          child: Container(
                            width: 45,

                            height: 45,

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(15),
                            ),

                            child: const Icon(
                              Icons.person_outline,

                              color: Color(0xFF2563EB),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // MONTHLY CARD
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2563EB), Color(0xFF60A5FA)],
                    ),

                    borderRadius: BorderRadius.circular(28),
                  ),

                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const SizedBox(height: 20),

                            const Text(
                              "Monthly Spending",

                              style: TextStyle(color: Colors.white70),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              formatTotal(),

                              style: const TextStyle(
                                color: Colors.white,

                                fontSize: 28,

                                fontWeight: FontWeight.w900,
                              ),
                            ),

                            const SizedBox(height: 5),

                            const Text(
                              "active subscriptions",

                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),

                      const MascotWidget(size: 90),
                    ],
                  ),
                ),

                const SizedBox(height: 25),
                buildTrackyInsight(),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: buildInfoCard(
                        "Active",

                        subscriptions.length.toString(),

                        Icons.check_circle_outline,

                        const Color(0xFF10B981),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: buildInfoCard(
                        "Expiring",

                        countExpiring(),

                        Icons.access_time,

                        const Color(0xFFF59E0B),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Upcoming Payment",

                  style: TextStyle(
                    fontSize: 20,

                    fontWeight: FontWeight.w900,

                    color: Color(0xFF183B56),
                  ),
                ),

                const SizedBox(height: 15),

                buildUpcomingPayment(),

                const SizedBox(height: 30),

                const Text(
                  "Spending Category",

                  style: TextStyle(
                    fontSize: 20,

                    fontWeight: FontWeight.w900,

                    color: Color(0xFF183B56),
                  ),
                ),

                const SizedBox(height: 15),

                buildCategorySpending(),

                const SizedBox(height: 30),

                const Text(
                  "Your Subscriptions",

                  style: TextStyle(
                    fontSize: 20,

                    fontWeight: FontWeight.w900,

                    color: Color(0xFF183B56),
                  ),
                ),

                const SizedBox(height: 15),

                buildSubscriptionList(),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,

                  height: 52,

                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),

                      foregroundColor: Colors.white,

                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),

                    onPressed: () {
                      routeTo(AddSubscriptionPage.path);
                    },

                    icon: const Icon(Icons.add),

                    label: const Text(
                      "Add Subscription",

                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String formatTotal() {
    double total = 0;

    for (final item in subscriptions) {
      total += item.price ?? 0;
    }

    return "Rp ${total.toStringAsFixed(0)}";
  }

  String countExpiring() {
    int count = 0;

    final now = DateTime.now();

    for (final item in subscriptions) {
      if (item.nextPaymentDate != null) {
        final diff = item.nextPaymentDate!.difference(now).inDays;

        if (diff <= 7) {
          count++;
        }
      }
    }

    return count.toString();
  }

  Widget buildTrackyInsight() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        children: [
          const MascotWidget(size: 55),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "Tracky Insight",

                  style: TextStyle(
                    fontSize: 16,

                    fontWeight: FontWeight.w900,

                    color: Color(0xFF183B56),
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "You currently manage ${subscriptions.length} subscriptions. Keep tracking your spending!",

                  style: const TextStyle(
                    color: Color(0xFF7B8FA1),

                    fontWeight: FontWeight.w500,

                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildUpcomingPayment() {
    if (subscriptions.isEmpty) {
      return emptyBox("No upcoming payment");
    }

    final upcoming = subscriptions
        .where((e) => e.nextPaymentDate != null)
        .toList();

    if (upcoming.isEmpty) {
      return emptyBox("No upcoming payment");
    }

    upcoming.sort((a, b) => a.nextPaymentDate!.compareTo(b.nextPaymentDate!));

    final item = upcoming.first;

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        children: [
          const Icon(Icons.calendar_month, color: Color(0xFF2563EB)),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              item.serviceName,

              style: const TextStyle(
                fontWeight: FontWeight.w800,

                color: Color(0xFF183B56),
              ),
            ),
          ),

          Text("Rp ${item.price?.toStringAsFixed(0) ?? "0"}"),
        ],
      ),
    );
  }

  Widget buildSubscriptionList() {
    if (subscriptions.isEmpty) {
      return Container(
        width: double.infinity,

        padding: const EdgeInsets.all(25),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(22),
        ),

        child: Column(
          children: [
            const MascotWidget(size: 70),

            const SizedBox(height: 15),

            const Text(
              "No subscriptions yet",

              style: TextStyle(
                fontSize: 17,

                fontWeight: FontWeight.w900,

                color: Color(0xFF183B56),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Start tracking your subscriptions\nand manage your spending smarter.",

              textAlign: TextAlign.center,

              style: TextStyle(color: Color(0xFF7B8FA1), fontSize: 14),
            ),
          ],
        ),
      );
    }

    return Column(
      children: subscriptions.map((item) {
        return buildSubscriptionCard(item);
      }).toList(),
    );
  }

  Widget buildInfoCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            width: 42,

            height: 42,

            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),

              borderRadius: BorderRadius.circular(14),
            ),

            child: Icon(icon, color: color),
          ),

          const SizedBox(height: 14),

          Text(
            value,

            style: const TextStyle(
              fontSize: 26,

              fontWeight: FontWeight.w900,

              color: Color(0xFF183B56),
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,

            style: const TextStyle(
              fontSize: 14,

              fontWeight: FontWeight.w600,

              color: Color(0xFF7B8FA1),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategorySpending() {
    if (subscriptions.isEmpty) {
      return const SizedBox();
    }

    Map<String, double> categoryTotal = {};

    for (final item in subscriptions) {
      final category = item.category ?? "Other";

      categoryTotal[category] =
          (categoryTotal[category] ?? 0) + (item.price ?? 0);
    }

    return Column(
      children: categoryTotal.entries.map((entry) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),

          padding: const EdgeInsets.all(18),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(18),
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                entry.key,

                style: const TextStyle(
                  fontWeight: FontWeight.w700,

                  color: Color(0xFF183B56),
                ),
              ),

              Text(
                "Rp ${entry.value.toStringAsFixed(0)}",

                style: const TextStyle(
                  fontWeight: FontWeight.w800,

                  color: Color(0xFF183B56),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget buildSubscriptionCard(Subscription item) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),

      onTap: () {
        debugPrint("CLICK ITEM: ${item.serviceName}");
        debugPrint("TYPE: ${item.runtimeType}");

        routeTo(SubscriptionDetailPage.path, data: {"subscription": item});
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 12),

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(22),
        ),

        child: Row(
          children: [
            Container(
              width: 48,

              height: 48,

              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),

                borderRadius: BorderRadius.circular(15),
              ),

              child: const Icon(Icons.subscriptions, color: Color(0xFF2563EB)),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    item.serviceName,

                    style: const TextStyle(
                      fontWeight: FontWeight.w800,

                      fontSize: 16,

                      color: Color(0xFF183B56),
                    ),
                  ),

                  Text(
                    item.category ?? "Other",

                    style: const TextStyle(color: Color(0xFF7B8FA1)),
                  ),
                ],
              ),
            ),

            Text(
              "Rp ${item.price?.toStringAsFixed(0) ?? "0"}",

              style: const TextStyle(
                fontWeight: FontWeight.w700,

                color: Color(0xFF183B56),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget emptyBox(String text) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(25),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        children: [
          const MascotWidget(size: 75),

          const SizedBox(height: 15),

          Text(
            text,

            style: const TextStyle(
              fontSize: 18,

              fontWeight: FontWeight.w800,

              color: Color(0xFF183B56),
            ),
          ),
        ],
      ),
    );
  }
}
