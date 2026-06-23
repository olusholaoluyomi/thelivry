import 'package:flutter/material.dart';

class RadioOptionsCard extends StatefulWidget {
  const RadioOptionsCard({super.key});

  @override
  State<RadioOptionsCard> createState() => _RadioOptionsCardState();
}

class _RadioOptionsCardState extends State<RadioOptionsCard> {
  int? selectedValue;

  // 👇 Define your 4 custom option texts here
  final List<String> optionTexts = [
    "I'm not in the mood",
    "Offer is not reasonable",
    "I'll move forward with someone else ",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 192,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E6E5)),
      ),
      child: Column(
        children: List.generate(optionTexts.length, (index) {
          return Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Radio<int>(
                        fillColor: MaterialStateProperty.resolveWith<Color>(
                          (states) {
                            if (states.contains(MaterialState.selected)) {
                              return Colors.green; // when selected
                            }
                            return const Color(0xFFA7AAA7); // when not selected
                          },
                        ),
                        value: index,
                        groupValue: selectedValue,
                        onChanged: (val) {
                          setState(() => selectedValue = val);
                        },
                      ),
                      Text(
                        optionTexts[index], // 👈 use your custom text here
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.2,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                // Divider that starts after the radio and ends before the edge
                if (index != optionTexts.length - 1)
                  const Padding(
                    padding: EdgeInsets.only(left: 20, right: 18),
                    child: Divider(
                      thickness: 1,
                      height: 1,
                      color: Color(0xFFE5E6E5),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
