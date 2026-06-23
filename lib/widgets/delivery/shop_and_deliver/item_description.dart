import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/replace_item.dart';

class ItemsCard extends StatefulWidget {
  final List<ItemData> items;

  const ItemsCard({
    super.key,
    required this.items,
  });

  @override
  State<ItemsCard> createState() => _ItemsCardState();
}

class _ItemsCardState extends State<ItemsCard> {
  int? expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE5E6E5), width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: List.generate(widget.items.length, (i) {
          final item = widget.items[i];
          final isExpanded = expandedIndex == i;

          return Column(
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    if (expandedIndex == i) {
                      expandedIndex = null;
                    } else {
                      expandedIndex = i;
                    }
                  });
                },
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "${i + 1}. ",
                            style: const TextStyle(
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w500,
                              color: Color(0xFFA7AAA7),
                              fontSize: 14,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            item.description,
                            style: const TextStyle(
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1A1A1A),
                              fontSize: 14,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                      item.price != null
                          ? Text(
                              item.price!,
                              style: const TextStyle(
                                fontFamily: "Inter",
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                height: 1.2,
                                color: Color(0xFF1A1A1A),
                              ),
                            )
                          : Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 231, 229),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    width: 1, color: const Color(0xFFEFFBEF)),
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                "Unavailable",
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                  color: Color(0xFFFF3B30),
                                  height: 1.2,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
              if (isExpanded)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: Color(0xFFEFFBEF),
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(width: 1, color: Color(0xFFEFFBEF)),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Replace item",
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              color: Color(0xFF008000),
                              height: 1.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                            showModalBottomSheet(
                              backgroundColor: Colors.white,
                              isScrollControlled: true,
                              context: context,
                              builder: (_) => ReplaceItem(),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                              color: Color(0xFFEFFBEF),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  width: 1, color: Color(0xFFEFFBEF)),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "Remove item",
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                color: Color(0xFF008000),
                                height: 1.2,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              if (i != widget.items.length - 1)
                const Divider(
                  color: Color(0xFFE5E6E5),
                  height: 1,
                  thickness: 1,
                ),
            ],
          );
        }),
      ),
    );
  }
}

class ItemData {
  final String description;
  final String? price;
  ItemData({required this.description, this.price});
}
