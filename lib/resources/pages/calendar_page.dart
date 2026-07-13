import 'package:flutter/material.dart';
import 'package:nylo_framework/nylo_framework.dart';

import '/app/models/subscription.dart';
import '/app/services/subscription_service.dart';

class CalendarPage extends NyStatefulWidget {
  static RouteView path = ("/calendar", (_) => CalendarPage());

  CalendarPage({super.key}) : super(child: () => _CalendarPageState());
}

class _CalendarPageState extends NyPage<CalendarPage> {
  List<Subscription> subscriptions = [];

  bool loading = true;

  DateTime selectedMonth = DateTime.now();

  DateTime? selectedDate;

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

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        title: const Text(
          "Payment Calendar",

          style: TextStyle(
            color: Color(0xFF183B56),

            fontWeight: FontWeight.w900,
          ),
        ),

        iconTheme: const IconThemeData(color: Color(0xFF183B56)),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  buildMonthHeader(),

                  const SizedBox(height: 20),

                  buildCalendar(),

                  const SizedBox(height: 30),

                  const Text(
                    "Selected Payment",

                    style: TextStyle(
                      fontSize: 20,

                      fontWeight: FontWeight.w900,

                      color: Color(0xFF183B56),
                    ),
                  ),

                  const SizedBox(height: 15),

                  buildSelectedPayment(),
                ],
              ),
            ),
    );
  }

  Widget buildMonthHeader() {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          IconButton(
            onPressed: () {
              setState(() {
                selectedMonth = DateTime(
                  selectedMonth.year,
                  selectedMonth.month - 1,
                );
              });
            },

            icon: const Icon(Icons.chevron_left),
          ),

          Text(
            "${monthName(selectedMonth.month)} ${selectedMonth.year}",

            style: const TextStyle(
              fontSize: 20,

              fontWeight: FontWeight.w900,

              color: Color(0xFF183B56),
            ),
          ),

          IconButton(
            onPressed: () {
              setState(() {
                selectedMonth = DateTime(
                  selectedMonth.year,
                  selectedMonth.month + 1,
                );
              });
            },

            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }

  Widget buildCalendar() {
    final days = DateUtils.getDaysInMonth(
      selectedMonth.year,
      selectedMonth.month,
    );

    final firstDay = DateTime(selectedMonth.year, selectedMonth.month, 1);

    final start = firstDay.weekday - 1;

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"].map((e) {
              return Text(
                e,

                style: const TextStyle(
                  fontWeight: FontWeight.w700,

                  color: Color(0xFF7B8FA1),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 15),

          GridView.builder(
            shrinkWrap: true,

            physics: const NeverScrollableScrollPhysics(),

            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,

              mainAxisSpacing: 8,

              crossAxisSpacing: 8,
            ),

            itemCount: days + start,

            itemBuilder: (context, index) {
              if (index < start) {
                return const SizedBox();
              }

              final day = index - start + 1;

              final date = DateTime(
                selectedMonth.year,

                selectedMonth.month,

                day,
              );

              final hasPayment = subscriptions.any(
                (item) =>
                    item.nextPaymentDate != null &&
                    item.nextPaymentDate!.day == day &&
                    item.nextPaymentDate!.month == selectedMonth.month &&
                    item.nextPaymentDate!.year == selectedMonth.year,
              );

              final selected =
                  selectedDate?.day == day &&
                  selectedDate?.month == selectedMonth.month;

              return InkWell(
                borderRadius: BorderRadius.circular(15),

                onTap: () {
                  setState(() {
                    selectedDate = date;
                  });
                },

                child: Container(
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF2563EB)
                        : hasPayment
                        ? const Color(0xFFEFF6FF)
                        : Colors.transparent,

                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Center(
                    child: Text(
                      day.toString(),

                      style: TextStyle(
                        fontWeight: FontWeight.w800,

                        color: selected
                            ? Colors.white
                            : const Color(0xFF183B56),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildSelectedPayment() {
    if (selectedDate == null) {
      return emptyCard("Select a date to see payment");
    }

    final result = subscriptions.where((item) {
      return item.nextPaymentDate != null &&
          item.nextPaymentDate!.day == selectedDate!.day &&
          item.nextPaymentDate!.month == selectedDate!.month &&
          item.nextPaymentDate!.year == selectedDate!.year;
    }).toList();

    if (result.isEmpty) {
      return emptyCard("No payment on this date");
    }

    final item = result.first;

    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            item.serviceName,

            style: const TextStyle(
              fontSize: 20,

              fontWeight: FontWeight.w900,

              color: Color(0xFF183B56),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Rp ${item.price?.toStringAsFixed(0) ?? "0"} / month",

            style: const TextStyle(
              fontWeight: FontWeight.w700,

              color: Color(0xFF2563EB),
            ),
          ),

          Text(
            item.category ?? "Other",

            style: const TextStyle(color: Color(0xFF7B8FA1)),
          ),
        ],
      ),
    );
  }

  Widget emptyCard(String text) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Text(text, style: const TextStyle(color: Color(0xFF7B8FA1))),
    );
  }

  String monthName(int month) {
    const months = [
      "January",

      "February",

      "March",

      "April",

      "May",

      "June",

      "July",

      "August",

      "September",

      "October",

      "November",

      "December",
    ];

    return months[month - 1];
  }
}
