class Subscription {
  final String? id;
  final String userId;
  final String serviceName;
  final String? description;
  final String? category;
  final double? price;
  final String? billingCycle;
  final DateTime? startDate;
  final DateTime? nextPaymentDate;
  final DateTime? trialEndDate;
  final String? status;
  final String? paymentMethod;
  final String? icon;
  final bool? isFavorite;
  final int? reminderDays;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Subscription({
    this.id,
    required this.userId,
    required this.serviceName,
    this.description,
    this.category,
    this.price,
    this.billingCycle,
    this.startDate,
    this.nextPaymentDate,
    this.trialEndDate,
    this.status,
    this.paymentMethod,
    this.icon,
    this.isFavorite,
    this.reminderDays,
    this.createdAt,
    this.updatedAt,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['id'],

      userId: json['user_id'],

      serviceName: json['service_name'],

      description: json['description'],

      category: json['category'],

      price: json['price'] != null ? (json['price'] as num).toDouble() : null,

      billingCycle: json['billing_cycle'],

      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'])
          : null,

      nextPaymentDate: json['next_payment_date'] != null
          ? DateTime.parse(json['next_payment_date'])
          : null,

      trialEndDate: json['trial_end_date'] != null
          ? DateTime.parse(json['trial_end_date'])
          : null,

      status: json['status'],

      paymentMethod: json['payment_method'],

      icon: json['icon'],

      isFavorite: json['is_favorite'],

      reminderDays: json['reminder_days'],

      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,

      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,

      'service_name': serviceName,

      'description': description,

      'category': category,

      'price': price,

      'billing_cycle': billingCycle,

      'start_date': startDate?.toIso8601String(),

      'next_payment_date': nextPaymentDate?.toIso8601String(),

      'trial_end_date': trialEndDate?.toIso8601String(),

      'status': status,

      'payment_method': paymentMethod,

      'icon': icon,

      'is_favorite': isFavorite,

      'reminder_days': reminderDays,

      'created_at': createdAt?.toIso8601String(),

      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
