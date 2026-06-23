import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/screens/partner/kyc_list.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class KYCScreen extends StatelessWidget {
  const KYCScreen({super.key});
  static const route = '/kyc';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Container(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 120,
            bottom: 60,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 50,
                children: [
                  Row(
                    spacing: 4,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/icons/icon-64.png',
                        width: 40,
                        height: 40,
                      ),
                      Text(
                        "Thelivry",
                        style: Theme.of(context).textTheme.titleMedium,
                      )
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 50),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x0D000000),
                          offset: Offset(0, 8),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      spacing: 12,
                      children: [
                        SizedBox(
                          height: 94,
                          width: 94,
                          child: Center(
                            child: Image.asset(
                              'assets/images/st-kyc-img.png',
                              width: 60,
                              height: 60,
                            ),
                          ),
                        ),
                        Text(
                          "Role upgraded",
                          style:
                              Theme.of(context).textTheme.labelLarge!.copyWith(
                                    color: Color(0xFF1A1A1A),
                                  ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            "You are now a delivery partner! Complete KYC verification to start accepting deliveries.",
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: Color(0xFF5A5E5A),
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Button(
                text: "Complete KYC Verification",
                icon: Icon(
                  Iconsax.box_1_copy,
                  size: 24,
                  color: Colors.white,
                ),
                onPressed: () {
                  Navigator.of(context)
                      .pushReplacementNamed(KYCListScreen.route);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
