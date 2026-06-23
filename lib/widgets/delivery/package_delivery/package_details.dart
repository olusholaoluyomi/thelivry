import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/item_label.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/edit_package_detail.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/utils.dart';

import 'package:thelivry_mobile_app/widgets/partner/upload_card.dart';

class PackageDetails extends StatelessWidget {
  const PackageDetails({super.key, this.onClose, required this.details});
  final void Function()? onClose;
  final Input$PackageInput details;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 16,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  "Package Details",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                    height: 1.2,
                    letterSpacing: -0.002,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onClose,
                child: const Icon(Icons.close, size: 20),
              ),
            ],
          ),
          Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ItemLabel(
                label: 'Item',
                value: details.name,
              ),
              ItemLabel(
                label: 'Quantity',
                value: details.quantity.toStringAsFixed(0),
              ),
              ItemLabel(
                label: 'Package dimension',
                value: dimensions[details.dimension] ?? '',
              ),
              ItemLabel(
                label: 'Estimated weight',
                value: '${details.estimatedWeight?.toStringAsFixed(0)}kg',
              ),
              Text(
                'Package condition',
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Inter',
                  fontSize: 14,
                  height: 1.4,
                  color: Color(0xFF7D827D),
                  letterSpacing: -0.001,
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Color(0xFFF3F7FC),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Fragile',
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                        fontSize: 14,
                        height: 1.4,
                        color: Color(0xFF5D95D9),
                        letterSpacing: -0.001,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Color(0xFFFBEEFB),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Perishable',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        fontSize: 14,
                        height: 1.4,
                        color: Color(0xFFD759D9),
                        letterSpacing: -0.001,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                'Package receipt',
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Inter',
                  fontSize: 14,
                  height: 1.4,
                  color: Color(0xFF7D827D),
                  letterSpacing: -0.001,
                ),
              ),
              UploadCard(
                uploadImageText: 'Uploaded receipt',
                onTap: () {},
              ),
              ItemLabel(
                label: 'Speacial instructions',
                value: details.instruction ?? '',
              ),
            ],
          ),
          Button(
            text: 'Edit Details',
            variant: Variant.white,
            type: Type.outline,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditPackageDetails(
                    onSave: (pack) {},
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
