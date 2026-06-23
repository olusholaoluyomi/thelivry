import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/utils.dart';

class PackageInformationDetailsScreen extends StatelessWidget {
  final Query$GetDelivery$getDelivery$packages item;
  const PackageInformationDetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(title: 'Package Details'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(15, 15, 15, 40),
          child: Column(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _labelValue(context, 'Item', item.name),
                  ),
                  CircularPercentIndicator(
                    radius: 20.0,
                    lineWidth: 3.0,
                    percent: 25 / 60,
                    center: const Text(
                      "0:25",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    progressColor: Colors.green,
                    backgroundColor: Colors.green.withValues(alpha: 0.2),
                    circularStrokeCap: CircularStrokeCap.round,
                  ),
                ],
              ),
              _labelValue(
                  context, 'Quantity', item.quantity.toStringAsFixed(0)),
              _labelValue(context, 'Package dimension',
                  dimensions[item.dimension] ?? ''),
              _labelValue(context, 'Estimated weight',
                  "${item.estimatedWeight!.toStringAsFixed(0)}kg"),
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _labelValue(context, 'Package condition', ''),
                  Row(
                    spacing: 12,
                    children: [
                      _chip('Fragile', const Color(0xFFE8F1FE),
                          const Color(0xFF4A90E2)),
                      _chip('Perishable', const Color(0xFFF8ECF9),
                          const Color(0xFFCC55D3)),
                    ],
                  ),
                ],
              ),
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _labelValue(context, 'Package receipt', ''),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F7F6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE5E6E5)),
                    ),
                    child: Row(
                      spacing: 10,
                      children: [
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedImage01,
                          color: const Color(0xFFE5E6E5),
                        ),
                        Expanded(
                          child: Text(
                            'Screenshot_20251803_Opay.jpg',
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: const Color(0xFFE5E6E5),
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              _labelValue(
                context,
                "Special instructions",
                item.instruction ?? ' ',
              )
            ],
          ),
        ),
      ),
    );
  }
}

// Small helpers for consistent label/value rows and condition chips
Widget _labelValue(BuildContext context, String label, String value) {
  return Column(
    spacing: 12,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: Theme.of(context)
            .textTheme
            .bodyMedium!
            .copyWith(color: const Color(0xFFA7AAA7)),
      ),
      if (value.isNotEmpty)
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: const Color(0xFF1A1A1A),
                fontWeight: FontWeight.w500,
              ),
        ),
    ],
  );
}

Widget _chip(String text, Color bg, Color fg) {
  return Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: fg,
        fontWeight: FontWeight.w500,
        fontSize: 12,
      ),
    ),
  );
}
