import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '/app/models/subscription.dart';
import '/app/services/subscription_service.dart';

import '/resources/pages/home_page.dart';
import '/resources/pages/edit_subscription_page.dart';
import '/resources/widgets/mascot_widget.dart';

class SubscriptionDetailPage extends NyStatefulWidget {
  static RouteView path = (
    "/subscription-detail",

    (_) => SubscriptionDetailPage(),
  );

  SubscriptionDetailPage({super.key})
    : super(child: () => _SubscriptionDetailPageState());
}

class _SubscriptionDetailPageState extends NyPage<SubscriptionDetailPage> {
  Subscription? item;

  bool deleting = false;

  @override
  void initState() {
    super.initState();

    final args = widget.data();

    debugPrint("RAW DATA DETAIL: $args");

    if (args is Map) {
      final value = args["subscription"];

      if (value is Subscription) {
        item = value;
      }
    }

    debugPrint("SUBSCRIPTION DETAIL: ${item?.serviceName}");
  }

  Future<void> deleteSubscription() async {
    if (item == null) {
      return;
    }

    setState(() {
      deleting = true;
    });

    try {
      await SubscriptionService.deleteSubscription(item!.id!);

      if (!mounted) return;

      routeTo(HomePage.path, navigationType: NavigationType.pushReplace);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }

    if (!mounted) return;

    setState(() {
      deleting = false;
    });
  }

  @override
  Widget view(BuildContext context) {
    final subscription = item;

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        iconTheme: const IconThemeData(color: Color(0xff183B56)),

        title: const Text(
          "Subscription Detail",

          style: TextStyle(
            color: Color(0xff183B56),
            fontWeight: FontWeight.w900,
          ),
        ),
      ),

      body: subscription == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  const MascotWidget(size: 90),

                  const SizedBox(height: 20),

                  const Text(
                    "Subscription not found",

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xff183B56),
                    ),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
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
                        Text(
                          subscription.serviceName,

                          style: const TextStyle(
                            fontSize: 28,

                            fontWeight: FontWeight.w900,

                            color: Color(0xff183B56),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          subscription.category ?? "Other",

                          style: const TextStyle(color: Color(0xff7B8FA1)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  detailCard(
                    "Price",
                    "Rp ${subscription.price?.toStringAsFixed(0) ?? "0"}",
                  ),

                  detailCard("Billing Cycle", subscription.billingCycle ?? "-"),

                  detailCard(
                    "Payment Method",
                    subscription.paymentMethod ?? "-",
                  ),

                  detailCard(
                    "Next Payment",
                    subscription.nextPaymentDate == null
                        ? "-"
                        : "${subscription.nextPaymentDate!.day}-${subscription.nextPaymentDate!.month}-${subscription.nextPaymentDate!.year}",
                  ),

                  detailCard(
                    "Reminder",
                    "${subscription.reminderDays ?? 0} days before",
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,

                    height: 52,

                    child: ElevatedButton(
                      onPressed: () {
                        routeTo(EditSubscriptionPage.path, data: subscription);
                      },

                      child: const Text("Edit Subscription"),
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,

                    height: 52,

                    child: OutlinedButton(
                      onPressed: deleting
                          ? null
                          : () async {
                              await deleteSubscription();
                            },

                      child: deleting
                          ? const CircularProgressIndicator()
                          : const Text("Delete Subscription"),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget detailCard(String title, String value) {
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
          Text(title, style: const TextStyle(color: Color(0xff7B8FA1))),

          Flexible(
            child: Text(
              value,

              style: const TextStyle(
                fontWeight: FontWeight.w700,

                color: Color(0xff183B56),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
