import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';

class FAQDetailScreen extends StatefulWidget {
  final String heading;
  final String text;

  const FAQDetailScreen({
    super.key,
    required this.heading,
    required this.text,
  });

  @override
  State<FAQDetailScreen> createState() => _FAQDetailScreenState();
}

class _FAQDetailScreenState extends State<FAQDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(
        title: '',
        actions: [
          Container(
            padding: EdgeInsets.only(right: 10),
            child: Ink(
              height: 40,
              width: 40,
              decoration: const ShapeDecoration(
                shape: CircleBorder(),
                color: Colors.white,
              ),
              child: IconButton(
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedCancel01,
                  size: 22,
                  color: Colors.black,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          )
        ],
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Container(
          padding: EdgeInsets.fromLTRB(16, 10, 16, 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                spacing: 24,
                children: [
                  Text(
                    widget.heading,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          color: Color(0xFF1A1A1A),
                        ),
                  ),
                  Text(
                    widget.text,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Color(0xFF5A5E5A),
                        ),
                  ),
                ],
              ),
              Column(
                spacing: 12,
                children: [
                  Container(
                    width: double.infinity,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        "Does this information answer your question?",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: Color(0xFF1A1A1A),
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ),
                  ),
                  Row(
                    spacing: 12,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: 96,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(60),
                            border: Border.all(
                              width: 1.5,
                              color: Color(0xFFF5F5F5),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Yes",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    color: Color(0xFF1A1A1A),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: 96,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(60),
                            border: Border.all(
                              width: 1.5,
                              color: Color(0xFFF5F5F5),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "No",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    color: Color(0xFF1A1A1A),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
