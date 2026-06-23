import 'package:flutter/material.dart';

class ShopandDeliverPaymentSuccessful extends StatefulWidget {
  const ShopandDeliverPaymentSuccessful({super.key});

  @override
  State<ShopandDeliverPaymentSuccessful> createState() =>
      _PaymentSuccessfulState();
}

class _PaymentSuccessfulState extends State<ShopandDeliverPaymentSuccessful> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Image.asset('assets/images/Frame-121075645.png'),
            Text(
              'Payment Successful',
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.2,
                  letterSpacing: -0.002,
                  color: Color(0xFF1A1A1A)),
            ),
            SizedBox(height: 10),
            Text(
              'Your shopping and delivery request is confirmed. The rider is heading to the store shortly ',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  height: 1.4,
                  letterSpacing: -0.002,
                  color: Color(0xFF1A1A1A)),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 55,
              child: TextField(
                readOnly: true,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: '₦3,200',
                  hintStyle: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      height: 1.2,
                      letterSpacing: -0.002,
                      fontWeight: FontWeight.w600),
                  filled: true,
                  fillColor: Color(0xFFEFFBEF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 18,
                    horizontal: 16,
                  ),
                ),
                style: const TextStyle(fontSize: 16),
              ),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
