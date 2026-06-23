import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/screens/partner/kyc_personal_details.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class KYCS {
  final Color color;
  final Widget icon;
  final String heading;
  final String text;
  KYCS({
    required this.color,
    required this.icon,
    required this.heading,
    required this.text,
  });
}

class KYCListScreen extends StatelessWidget {
  const KYCListScreen({super.key});
  static const route = '/kyc-list';

  @override
  Widget build(BuildContext context) {
    List<KYCS> kycs = [
      KYCS(
        color: Color(0xFFEFFBEF),
        icon: Icon(
          Iconsax.user,
          color: Color(0xFF008000),
          size: 24,
        ),
        heading: "Personal details",
        text:
            "You will provide either a National ID, Driver’s license or any other verifiable means of identification, as well as proof of address.",
      ),
      KYCS(
        color: Color(0xFFF1FFFD),
        icon: Icon(
          Iconsax.document_1,
          color: Color(0xFF02A58D),
          size: 24,
        ),
        heading: "ID documents",
        text:
            "You will provide either a National ID, Driver’s license or any other verifiable means of identification, as well as proof of address.",
      ),
      KYCS(
        color: Color(0xFFFFEDFF),
        icon: Icon(
          Iconsax.car,
          color: Color(0xFFA70DA7),
          size: 24,
        ),
        heading: "Transportation type",
        text:
            "The specific mode of transportation you employ and their specifications.",
      ),
      KYCS(
        color: Color(0xFFFFF5EA),
        icon: Icon(
          Iconsax.map_1,
          color: Color(0xFFE97D06),
          size: 24,
        ),
        heading: "Operation area",
        text:
            "The geographic area in which you prefer to be delivering packages and your availability schedule.",
      ),
    ];

    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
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
                    Column(
                      spacing: 6,
                      children: [
                        Text(
                          "Let’s get to know you",
                          style:
                              Theme.of(context).textTheme.titleMedium!.copyWith(
                                    color: Color(0xFF1A1A1A),
                                  ),
                        ),
                        Text(
                          "Details you are expected to provide are:",
                          style:
                              Theme.of(context).textTheme.bodyLarge!.copyWith(
                                    color: Color(0xFFA7AAA7),
                                  ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      children: kycs.map((item) {
                        return Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16),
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
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            spacing: 8,
                            children: [
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: item.color,
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Center(
                                  child: item.icon,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  spacing: 8,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.heading,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge!
                                          .copyWith(
                                            color: Color(0xFF1A1A1A),
                                          ),
                                    ),
                                    Text(
                                      item.text,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall!
                                          .copyWith(
                                            color: Color(0xFF7D827D),
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                SizedBox(
                  height: 40,
                ),
                Column(
                  spacing: 12,
                  children: [
                    SizedBox(
                      width: 300,
                      child: Text(
                        "By clicking on Accept and Proceed, you consent to provide us with the requested data.",
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: Color(0xFF7D827D),
                            ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Button(
                      text: "Accept and Continue",
                      onPressed: () {
                        Navigator.of(context).pushReplacementNamed(
                            KYCPersonalDetailsScreen.route);
                      },
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
