import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/screens/profile/faq_detail.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';

class FAQItem {
  final String heading;
  final String text;
  FAQItem({
    required this.heading,
    required this.text,
  });
}

class FAQ {
  final String heading;
  final List<FAQItem> item;
  FAQ({
    required this.heading,
    required this.item,
  });
}

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});
  static const route = '/faq';

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  bool _isCustomer = true;

  @override
  Widget build(BuildContext context) {
    final List<FAQ> customers = [
      FAQ(heading: "Requesting a Service", item: [
        FAQItem(
          heading: "About Thelivry",
          text:
              "You can send most legal items that fit within our dispatch partners' vehicle capacity. Prohibited items include hazardous materials, illegal substances, live animals, firearms, and highly perishable goods requiring special handling. Please refer to our Terms of Service for a complete list.",
        ),
      ]),
    ];

    final List<FAQ> partners = [
      FAQ(heading: "Becoming a Delivery Partner", item: [
        FAQItem(
          heading:
              "What are the requirements to become a Thelivry Delivery Partner?",
          text:
              "You can send most legal items that fit within our dispatch partners' vehicle capacity. Prohibited items include hazardous materials, illegal substances, live animals, firearms, and highly perishable goods requiring special handling. Please refer to our Terms of Service for a complete list.",
        ),
      ]),
    ];

    return Scaffold(
      appBar: AppBarWithTitle(title: 'FAQs'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 10, 16, 30),
          child: Column(
            spacing: 16,
            children: [
              Container(
                padding: EdgeInsets.all(4),
                height: 42,
                decoration: BoxDecoration(
                  border: BoxBorder.all(
                    width: 1,
                    color: Color(0xFF76BC76),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () => setState(() => _isCustomer = true),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color:
                                _isCustomer ? Color(0xFF76BC76) : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Customers",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    color: _isCustomer
                                        ? Colors.white
                                        : Color(0xFF7D827D),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () => setState(() => _isCustomer = false),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color:
                                !_isCustomer ? Color(0xFF76BC76) : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Delivery Partners",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    color: !_isCustomer
                                        ? Colors.white
                                        : Color(0xFF7D827D),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: (_isCustomer ? customers : partners).map((el) {
                  return Column(
                    spacing: 12,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        el.heading,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: Color(0xFFA7AAA7)),
                      ),
                      Column(
                        spacing: 8,
                        children: el.item.map(
                          (item) {
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (ctx) => FAQDetailScreen(
                                      heading: item.heading,
                                      text: item.text,
                                    ),
                                  ),
                                );
                              },
                              child: SizedBox(
                                height: 44,
                                width: double.infinity,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.heading,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .copyWith(
                                              color: Color(0xFF1A1A1A),
                                            ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      size: 22,
                                      color: Color(0xFFCBCDCB),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ).toList(),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
