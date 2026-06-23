import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/screens/partner/kyc_availability.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class KycDetailSubmittedPopup extends StatelessWidget {
  const KycDetailSubmittedPopup({super.key});
  static const route = '/kyc-detail-submitted-popup';

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 9),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        width: MediaQuery.of(context).size.width * 0.85,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/9-5.png',
              width: 112,
              height: 112,
            ),
            const SizedBox(height: 16),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "Welcome ",
                    style: TextStyle(
                        fontSize: 24,
                        height: 1.3,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.002),
                  ),
                  TextSpan(
                    text: "Abdussamad!",
                    style: TextStyle(
                        fontSize: 24,
                        height: 1.3,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.002),
                  ),
                  TextSpan(
                    text: "Our newest delivery partner ",
                    style: TextStyle(
                        fontSize: 24,
                        height: 1.3,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.002),
                  ),
                  TextSpan(
                    text: "😃⚡",
                    style: TextStyle(
                        fontSize: 24,
                        height: 1.3,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.002),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              "While your credentials are being reviewed, you should complete your sign-up by setting up your availabilty schedule, this will enable us to know when delivery orders will be shown to you and when they will not  ",
              style: TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  color: Color(0xFF5A5E5A),
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.001),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Button(
              text: 'Set your Availability ',
              onPressed: () {
                Navigator.of(context)
                    .pushReplacementNamed(KycAvailability.route);
              },
            )
          ],
        ),
      ),
    );
  }
}
