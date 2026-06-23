import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});
  static const route = '/notification';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(title: 'Notification'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(15),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Today'.toUpperCase(),
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: Color(0xFF7D827D),
                    ),
              ),
              Column(
                spacing: 10,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 1,
                          color: Color(0xFFE5E6E5),
                        ),
                      ),
                    ),
                    child: Row(
                      spacing: 10,
                      children: [
                        SvgPicture.asset(
                          'assets/images/d-box.svg',
                          width: 40,
                          height: 40,
                        ),
                        Expanded(
                          child: Column(
                            spacing: 5,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Your package is delivered!',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(
                                          color: Color(0xFF1A1A1A),
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                  Container(
                                    height: 6,
                                    width: 6,
                                    decoration: BoxDecoration(
                                      color: Color(0xFF76BC76),
                                      shape: BoxShape.circle,
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 249,
                                    child: Text(
                                      'Your package (TLV-91203OKD) has been picked up from Oke Odo and now on the way to its destination.',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall!
                                          .copyWith(
                                            color: Color(0xFF7D827D),
                                          ),
                                    ),
                                  ),
                                  Text(
                                    'Now',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(
                                          color: Color(0xFFA7AAA7),
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
