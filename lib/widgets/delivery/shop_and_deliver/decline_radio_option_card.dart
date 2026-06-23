import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class DeclineRadioOptionCard extends StatefulWidget {
  const DeclineRadioOptionCard({super.key});

  @override
  State<DeclineRadioOptionCard> createState() => _DeclineRadioOptionCardState();
}

class _DeclineRadioOptionCardState extends State<DeclineRadioOptionCard> {
  int? selectedValue;
  //final TextEditingController _otherController = TextEditingController();

  final List<String> optionTexts = [
    "Item not available",
    "Location is closed",
    "Price disagreement",
    "Changed my mind",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E6E5)),
      ),
      child: Column(
        children: [
          // options
          ...List.generate(optionTexts.length, (index) {
            return Column(
              children: [
                Row(
                  children: [
                    Radio<int>(
                      fillColor: MaterialStateProperty.resolveWith<Color>(
                        (states) {
                          if (states.contains(MaterialState.selected)) {
                            return Colors.green;
                          }
                          return const Color(0xFFA7AAA7);
                        },
                      ),
                      value: index,
                      groupValue: selectedValue,
                      onChanged: (val) {
                        setState(() => selectedValue = val);
                      },
                    ),
                    Text(
                      optionTexts[index],
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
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
            );
          }),

          if (selectedValue == optionTexts.length - 1)
            Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Input()),
        ],
      ),
    );
  }
}
