import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/delivery/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';

class ConfirmPayment extends StatefulWidget {
  final Query$GetDelivery$getDelivery delivery;
  const ConfirmPayment({super.key, required this.delivery});

  @override
  State<ConfirmPayment> createState() => _ConfirmPaymentState();
}

class _ConfirmPaymentState extends State<ConfirmPayment> {
  bool _done = false;

  void _popWith(Subscription$DeliveryChangeById$deliveryChangeById latest) {
    if (_done || !mounted) return;
    _done = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.of(context).pop(latest);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(
        alpha: 0.5,
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              spacing: 10,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/icon-android-1024.png',
                  height: 60,
                  width: 56.36,
                ),
                Column(
                  spacing: 8,
                  children: const [
                    Text(
                      "Please wait while we confirm your payment",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "This may take a few moments",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.2,
                        letterSpacing: -0.001,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Subscription$DeliveryChangeById$Widget(
            options: Options$Subscription$DeliveryChangeById(
              variables: Variables$Subscription$DeliveryChangeById(
                deliveryId: widget.delivery.id,
              ),
            ),
            builder: (subResult) {
              final latest = subResult.parsedData?.deliveryChangeById;
              if (latest != null &&
                  latest.status != Enum$DeliveryStatus.Assigned) {
                _popWith(latest);
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
