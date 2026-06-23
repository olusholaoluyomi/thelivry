import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/delivered_and_rating.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/rider_info_card.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class RiderAtPickup extends StatefulWidget {
  final Query$GetDelivery$getDelivery delivery;
  const RiderAtPickup({super.key, required this.delivery});

  @override
  State<RiderAtPickup> createState() => _RiderAtPickupState();
}

class _RiderAtPickupState extends State<RiderAtPickup> {
  bool _myPackage = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 20,
          children: [
            Column(
              spacing: 10,
              children: [
                Column(
                  spacing: 24,
                  children: [
                    if (_myPackage)
                      Image.asset('assets/images/phone-success.png'),
                    if (!_myPackage) Image.asset('assets/images/215.png'),
                    Text(
                      _myPackage
                          ? 'Rider has arrived at pickup location'
                          : 'Not your package?',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        height: 1.2,
                        letterSpacing: -0.002,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFEF6EC),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  child: Row(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_myPackage)
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedInformationCircle,
                          color: Color(0xFFFF8C00),
                          size: 18,
                        ),
                      Expanded(
                        child: Column(
                          spacing: 4,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (_myPackage)
                              Text(
                                'Package verification',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2,
                                  color: Color(0xFFFF8C00),
                                ),
                              ),
                            Text(
                              _myPackage
                                  ? 'Please confirm package picture below'
                                  : 'Please describe your package below or contact rider directly',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF5A5E5A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (_myPackage)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE5E6E5)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedAlbum02,
                              size: 24.0,
                              color: Colors.green,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '202518037857y8e09ru0.jpg',
                              //or use 'receipt'
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            // Handle tap
                          },
                          child: Container(
                            width: 72, // Figma width
                            height: 28, // Figma height
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12), // Figma padding-left/right
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(
                                  0xFFE7F9E7), // light green background
                              borderRadius:
                                  BorderRadius.circular(12), // border-radius
                              border: Border.all(
                                color: const Color(0xFFEFFBEF), // border color
                                width: 1,
                              ),
                              boxShadow: [
                                const BoxShadow(
                                  color: Color(0x2020202E), // shadow #2020202E
                                  offset: Offset(0, 1),
                                  blurRadius: 2,
                                  spreadRadius: 0,
                                ),
                                const BoxShadow(
                                  color: Color(
                                      0xFFE7F9E7), // outer subtle border effect
                                  offset: Offset(0, 0),
                                  blurRadius: 0,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: const Text(
                              'View',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.green, // text color
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                RiderInfoCard(
                  showCall: true,
                  showMessage: true,
                  showDeliveries: true,
                  deliveriesNumOrRole: 'Dispatcher',
                  showRating: false,
                  delivery: widget.delivery,
                ),
                if (!_myPackage)
                  Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Package description',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                          letterSpacing: -0.001,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      Input(
                        maxLength: 200,
                        maxLines: 4,
                      ),
                    ],
                  ),
              ],
            ),
            if (_myPackage)
              Column(
                children: [
                  Button(
                    prefixIcon: Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 24,
                    ),
                    text: 'Confirm Package',
                    onPressed: () {
                      showDialog(
                        context: context,
                        barrierDismissible:
                            false, // prevent closing on tap outside
                        builder: (context) {
                          return Dialog(
                            backgroundColor: const Color(0xFFF5F5F5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: SizedBox(
                              height:
                                  size.height * 0.65, // 65% of screen height
                              width: size.width * 0.9, // 90% of screen width
                              child: const DeliveredAndRating(),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  Button(
                    text: 'Not my package',
                    type: Type.outline,
                    side: BorderSide(color: Color(0x000000)),
                    onPressed: () {
                      setState(() {
                        _myPackage = false;
                      });
                      // showModalBottomSheet(
                      //   isScrollControlled: true,
                      //   context: context,
                      //   builder: (_) => NotMyPackage(),
                      // );
                    },
                  ),
                ],
              )
            else
              Button(
                text: 'Submit',
                onPressed: () {},
              )
          ],
        ),
      ),
    );
  }
}
