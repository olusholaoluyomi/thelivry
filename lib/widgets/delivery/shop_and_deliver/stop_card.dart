import 'package:flutter/material.dart';

class StopCard extends StatefulWidget {
  final List<String> items;

  const StopCard({
    super.key,
    required this.items,
  });

  @override
  State<StopCard> createState() => _StopCardState();
}

class _StopCardState extends State<StopCard> {
  int? expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: widget.items.asMap().entries.map((el) {
          final item = el.value;
          final i = el.key;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${i + 1}. ",
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFA7AAA7),
                        fontSize: 14,
                        height: 1.2,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.fromLTRB(10, 0, 0, 10),
                        decoration: BoxDecoration(
                            border: i != widget.items.length - 1
                                ? Border(
                                    bottom: BorderSide(
                                        width: 1, color: Color(0xFFE5E6E5)))
                                : null),
                        child: Text(
                          item,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1A1A1A),
                            fontSize: 14,
                            height: 1.2,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
