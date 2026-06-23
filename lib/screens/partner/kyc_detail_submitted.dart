import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/screens/partner/kyc_detailsubmitted_popup.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class KycDetailSubmittedScreen extends StatelessWidget {
  const KycDetailSubmittedScreen({super.key});
  static const route = '/kyc-detail-submitted';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
          child: Column(
            children: [
              // Main content centered vertically
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 94,
                        width: 94,
                        child: Image.asset(
                          'assets/images/Male-Memojis.png',
                          width: 112,
                          height: 112,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Details Submitted",
                        textAlign: TextAlign.center,
                        style:
                            Theme.of(context).textTheme.titleMedium!.copyWith(
                                  color: const Color(0xFF1A1A1A),
                                  height: 1.2,
                                  letterSpacing: -0.002,
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          "Your credential submission is successful and is now being reviewed, this usually takes 24 - 36 hours.",
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: const Color(0xFF5A5E5A),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                    height: 1.4,
                                    letterSpacing: -0.001,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Button at bottom
              Button(
                text: "Go to App",
                onPressed: () {
                  showDialog(
                    context: context,
                    requestFocus: true,
                    barrierColor: Colors.grey,
                    barrierDismissible: false,
                    builder: (_) => const KycDetailSubmittedPopup(),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
