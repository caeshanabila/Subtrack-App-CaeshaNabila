import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '/app/models/subscription.dart';
import '/app/services/subscription_service.dart';

import '/resources/pages/home_page.dart';

class EditSubscriptionPage extends NyStatefulWidget {
  static RouteView path = ("/edit-subscription", (_) => EditSubscriptionPage());

  EditSubscriptionPage({super.key})
    : super(child: () => _EditSubscriptionPageState());
}

class _EditSubscriptionPageState extends NyPage<EditSubscriptionPage> {
  Subscription? item;

  late TextEditingController serviceController;

  late TextEditingController descriptionController;

  late TextEditingController priceController;

  late TextEditingController reminderController;

  String category = "Other";

  String billingCycle = "Monthly";

  String paymentMethod = "Card";

  DateTime? nextPaymentDate;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    final data = widget.data();

    debugPrint("EDIT DATA MASUK : ${data.runtimeType}");

    if (data is Subscription) {
      item = data;
    }

    debugPrint("EDIT SUBSCRIPTION : ${item?.serviceName}");

    serviceController = TextEditingController(text: item?.serviceName ?? "");

    descriptionController = TextEditingController(
      text: item?.description ?? "",
    );

    priceController = TextEditingController(
      text: item?.price?.toStringAsFixed(0) ?? "",
    );

    reminderController = TextEditingController(
      text: item?.reminderDays?.toString() ?? "3",
    );

    category = item?.category ?? "Other";

    billingCycle = item?.billingCycle ?? "Monthly";

    paymentMethod = item?.paymentMethod ?? "Card";

    nextPaymentDate = item?.nextPaymentDate;
  }

  final categories = [
    "Entertainment",

    "Music",

    "Productivity",

    "Cloud Storage",

    "Gaming",

    "Other",
  ];

  final billingOptions = ["Monthly", "Yearly"];

  final paymentOptions = ["Card", "Bank Transfer", "E-Wallet"];

  @override
  void dispose() {
    serviceController.dispose();

    descriptionController.dispose();

    priceController.dispose();

    reminderController.dispose();

    super.dispose();
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,

      firstDate: DateTime.now(),

      lastDate: DateTime(2035),

      initialDate: nextPaymentDate ?? DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        nextPaymentDate = picked;
      });
    }
  }

  Future<void> saveChanges() async {
    if (loading) return;

    final old = item;

    debugPrint("SAVE CLICK");
    debugPrint("ITEM : ${old?.serviceName}");
    debugPrint("ID : ${old?.id}");

    if (old == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Data subscription tidak ditemukan")),
      );
      return;
    }

    if (serviceController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Service name cannot be empty")),
      );
      return;
    }

    final price = double.tryParse(priceController.text.trim());

    if (price == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Price must be number")));
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final updated = Subscription(
        id: old.id,

        userId: old.userId,

        serviceName: serviceController.text.trim(),

        description: descriptionController.text.trim(),

        category: category,

        price: price,

        billingCycle: billingCycle,

        startDate: old.startDate,

        nextPaymentDate: nextPaymentDate,

        trialEndDate: old.trialEndDate,

        status: old.status,

        paymentMethod: paymentMethod,

        icon: old.icon,

        isFavorite: old.isFavorite,

        reminderDays: int.tryParse(reminderController.text) ?? 3,

        createdAt: old.createdAt,

        updatedAt: DateTime.now(),
      );

      debugPrint("UPDATE ID : ${updated.id}");
      debugPrint("UPDATE NAME : ${updated.serviceName}");

      await SubscriptionService.updateSubscription(updated);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.white,
          behavior: SnackBarBehavior.floating,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Color(0xFF22C55E)),

              SizedBox(width: 12),

              Expanded(
                child: Text(
                  "Subscription updated successfully",
                  style: TextStyle(
                    color: Color(0xFF183B56),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      );

      await Future.delayed(const Duration(milliseconds: 300));

      routeTo(HomePage.path, navigationType: NavigationType.pushReplace);
    } catch (e) {
      debugPrint("UPDATE ERROR : $e");

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  InputDecoration inputStyle(String label) {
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

      style: const TextStyle(color: Color(0xFF183B56)),

      decoration: inputStyle(label),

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

        iconTheme: const IconThemeData(color: Color(0xFF183B56)),

        title: const Text(
          "Edit Subscription",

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
            TextField(
              controller: serviceController,

              style: const TextStyle(color: Color(0xFF183B56)),

              decoration: inputStyle("Service Name"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: descriptionController,

              maxLines: 3,

              style: const TextStyle(color: Color(0xFF183B56)),

              decoration: inputStyle("Description"),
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

              decoration: inputStyle("Price"),
            ),

            const SizedBox(height: 16),

            dropdownField("Billing Cycle", billingCycle, billingOptions, (
              value,
            ) {
              setState(() {
                billingCycle = value;
              });
            }),

            const SizedBox(height: 16),

            dropdownField("Payment Method", paymentMethod, paymentOptions, (
              value,
            ) {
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

              decoration: inputStyle("Reminder Days"),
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

                onPressed: loading ? null : saveChanges,

                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Save Changes",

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
