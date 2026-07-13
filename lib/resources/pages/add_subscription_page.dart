import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '/app/models/subscription.dart';
import '/app/services/subscription_service.dart';
import '/app/services/supabase_service.dart';
import '/config/error_handler.dart';

import '/resources/pages/home_page.dart';

class AddSubscriptionPage extends StatefulWidget {
  static RouteView path = (
    "/add-subscription",

    (_) => const AddSubscriptionPage(),
  );

  const AddSubscriptionPage({super.key});

  @override
  State<AddSubscriptionPage> createState() => _AddSubscriptionPageState();
}

class _AddSubscriptionPageState extends State<AddSubscriptionPage> {
  final serviceController = TextEditingController();

  final descriptionController = TextEditingController();

  final priceController = TextEditingController();

  final reminderController = TextEditingController(text: "3");

  String category = "Entertainment";

  String billingCycle = "Monthly";

  String paymentMethod = "Card";

  DateTime? nextPaymentDate;

  bool loading = false;

  final categories = [
    "Entertainment",

    "Music",

    "Productivity",

    "Cloud Storage",

    "Gaming",

    "Other",
  ];

  final billingCycles = ["Monthly", "Yearly"];

  final payments = ["Card", "Bank Transfer", "E-Wallet"];

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,

      firstDate: DateTime.now(),

      lastDate: DateTime(2035),

      initialDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        nextPaymentDate = date;
      });
    }
  }

  Future<void> saveSubscription() async {
    if (loading) {
      return;
    }

    if (serviceController.text.trim().isEmpty ||
        priceController.text.trim().isEmpty ||
        nextPaymentDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.white,

          behavior: SnackBarBehavior.floating,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          content: Row(
            children: const [
              Icon(Icons.warning_amber_rounded, color: Colors.orange),

              SizedBox(width: 12),

              Expanded(
                child: Text(
                  "Please complete required fields",
                  style: TextStyle(
                    color: Color(0xff183B56),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      );

      return;
    }

    final price = double.tryParse(priceController.text.trim());

    if (price == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Price must be a number")));

      return;
    }

    final reminder = int.tryParse(reminderController.text.trim()) ?? 3;

    setState(() {
      loading = true;
    });

    try {
      final user = SupabaseService.client.auth.currentUser;

      if (user == null) {
        throw Exception("User not logged in");
      }

      final subscription = Subscription(
        id: null,

        userId: user.id,

        serviceName: serviceController.text.trim(),

        description: descriptionController.text.trim(),

        category: category,

        price: price,

        billingCycle: billingCycle,

        startDate: DateTime.now(),

        nextPaymentDate: nextPaymentDate,

        trialEndDate: null,

        status: "active",

        paymentMethod: paymentMethod,

        icon: "subscription",

        isFavorite: false,

        reminderDays: reminder,

        createdAt: null,

        updatedAt: null,
      );

      await SubscriptionService.addSubscription(subscription);

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.white,

          behavior: SnackBarBehavior.floating,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          content: Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.green),

              SizedBox(width: 12),

              Text(
                "Subscription added successfully",
                style: TextStyle(
                  color: Color(0xff183B56),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      );

      routeTo(HomePage.path, navigationType: NavigationType.pushReplace);
    } catch (e) {
      if (!mounted) {
        return;
      }

      ErrorHandler.show(context, e);
    }

    if (!mounted) {
      return;
    }

    setState(() {
      loading = false;
    });
  }

  @override
  void dispose() {
    serviceController.dispose();

    descriptionController.dispose();

    priceController.dispose();

    reminderController.dispose();

    super.dispose();
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,

      labelStyle: const TextStyle(color: Color(0xFF7B8FA1)),

      floatingLabelStyle: const TextStyle(color: Color(0xFF2563EB)),

      filled: true,

      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),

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

  Widget dropdownField(
    String label,

    String value,

    List<String> items,

    Function(String) onChanged,
  ) {
    return DropdownButtonFormField<String>(
      initialValue: value,

      dropdownColor: Colors.white,

      style: const TextStyle(color: Color(0xFF183B56), fontSize: 16),

      decoration: inputDecoration(label),

      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,

          child: Text(item, style: const TextStyle(color: Color(0xFF183B56))),
        );
      }).toList(),

      onChanged: (value) {
        if (value != null) {
          onChanged(value);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        title: const Text(
          "Add Subscription",

          style: TextStyle(
            color: Color(0xFF183B56),

            fontWeight: FontWeight.w900,
          ),
        ),

        iconTheme: const IconThemeData(color: Color(0xFF183B56)),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            TextField(
              controller: serviceController,

              style: const TextStyle(color: Color(0xFF183B56)),

              decoration: inputDecoration("Service Name"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: descriptionController,

              maxLines: 3,

              style: const TextStyle(color: Color(0xFF183B56)),

              decoration: inputDecoration("Description"),
            ),

            const SizedBox(height: 16),

            dropdownField("Category", category, categories, (value) {
              setState(() {
                category = value;
              });
            }),

            const SizedBox(height: 16),

            TextField(
              controller: priceController,

              keyboardType: TextInputType.number,

              style: const TextStyle(color: Color(0xFF183B56)),

              decoration: inputDecoration("Price"),
            ),

            const SizedBox(height: 16),

            dropdownField("Billing Cycle", billingCycle, billingCycles, (
              value,
            ) {
              setState(() {
                billingCycle = value;
              });
            }),

            const SizedBox(height: 16),

            dropdownField("Payment Method", paymentMethod, payments, (value) {
              setState(() {
                paymentMethod = value;
              });
            }),

            const SizedBox(height: 16),

            InkWell(
              borderRadius: BorderRadius.circular(16),

              onTap: pickDate,

              child: Container(
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(16),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      nextPaymentDate == null
                          ? "Next Payment Date"
                          : "${nextPaymentDate!.day}-${nextPaymentDate!.month}-${nextPaymentDate!.year}",

                      style: const TextStyle(color: Color(0xFF7B8FA1)),
                    ),

                    const Icon(Icons.calendar_month, color: Color(0xFF2563EB)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: reminderController,

              keyboardType: TextInputType.number,

              style: const TextStyle(color: Color(0xFF183B56)),

              decoration: inputDecoration("Reminder Days Before"),
            ),

            const SizedBox(height: 30),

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

                onPressed: loading ? null : saveSubscription,

                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Save Subscription",

                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
