import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/interactive_star.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class DeliveredAndRating extends StatelessWidget {
  const DeliveredAndRating({super.key});

  @override
  Widget build(BuildContext context) {
    final double maxHeight = MediaQuery.of(context).size.height * 0.8;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 10, right: 15, bottom: 5, left: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/images/Frame-121075645.png'),
              const SizedBox(height: 10),
              const Text(
                'Package Delivered',
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                    height: 1.2,
                    letterSpacing: -0.002,
                    color: Color(0xFF1A1A1A)),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your package has been successfully delivered',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    height: 1.4,
                    letterSpacing: -0.002,
                    color: Color(0xFF7D827D)),
              ),
              const SizedBox(height: 15),
              const Text(
                'How was your experience?',
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    height: 1.4,
                    letterSpacing: -0.001,
                    color: Color(0xFF1A1A1A)),
              ),
              const SizedBox(height: 10),
              StarRating(
                starCount: 5, // total stars
                starSize: 30, // size of each star
                onRatingChanged: (rating) {},
              ),
              const SizedBox(height: 10),
              const Divider(),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(
                        text: "Tell us more ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: "(optional)",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Input(
                maxLength: 200,
                maxLines: 5,
                fillColor: Colors.grey[300],
              ),
              const SizedBox(height: 10),
              Button(
                text: 'Done',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
