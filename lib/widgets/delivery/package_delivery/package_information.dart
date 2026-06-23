import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/edit_package_detail.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/package_details.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/utils.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_item.dart';

enum Screen { base, packageDetail }

class PackageInformation extends ConsumerStatefulWidget {
  const PackageInformation({super.key, this.onPressed, this.onClose});
  final void Function()? onPressed;
  final void Function()? onClose;

  @override
  ConsumerState<PackageInformation> createState() => _PackageInformationState();
}

class _PackageInformationState extends ConsumerState<PackageInformation> {
  Screen _screen = Screen.base;
  Input$PackageInput? _selected;

  @override
  Widget build(BuildContext context) {
    if (_screen == Screen.packageDetail && _selected != null) {
      return PackageDetails(
        details: _selected!,
        onClose: () {
          setState(() {
            _selected = null;
            _screen = Screen.base;
          });
        },
      );
    }

    final delivery = ref.watch(deliveryProvider);
    final setDelivery = ref.watch(deliveryProvider.notifier);

    return Column(
      spacing: 30,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Expanded(
              child: Text(
                "Package Information",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.2,
                  letterSpacing: -0.002,
                ),
              ),
            ),
            GestureDetector(
              onTap: widget.onClose,
              child: const Icon(Icons.close, size: 20),
            ),
          ],
        ),
        if (delivery != null && delivery.packages != null)
          Column(
            children: delivery.packages?.asMap().entries.map((el) {
                  final index = el.key;
                  return PackageItem(
                    key: ValueKey(index),
                    quantity: el.value.quantity.toStringAsFixed(0),
                    description:
                        '${el.value.condition != null ? "${condition[el.value.condition]} " : ''} ${el.value.name}, ${el.value.estimatedWeight != null ? "estimated to be ${el.value.estimatedWeight!.toStringAsFixed(0)}kg and" : ''} ${dimensions[el.value.dimension]} dimension',
                    onTap: () => {
                      setState(() {
                        _selected = el.value;
                        _screen = Screen.packageDetail;
                      })
                    },
                    onEdit: () => (),
                    onDelete: () {
                      final existing = delivery.packages!;
                      final updatedPackages = List.of(existing)
                        ..removeAt(index);
                      setDelivery.set(
                        delivery.copyWith(
                          packages: updatedPackages,
                        ),
                      );
                    },
                  );
                }).toList() ??
                [],
          ),
        Column(
          spacing: 5,
          children: [
            Button(
              text: 'Add package',
              variant: Variant.white,
              type: Type.outline,
              side: const BorderSide(color: Color(0x00FFFFFF)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditPackageDetails(
                      onSave: (pack) {
                        if (delivery == null) return;
                        final existing = delivery.packages ?? [];
                        final updatedPackages = [...existing, pack];
                        setDelivery.set(
                          delivery.copyWith(
                            packages: updatedPackages,
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
            Button(
              text: 'Continue',
              onPressed: () {
                if (delivery?.packages?.isEmpty ?? true) {
                  return;
                }
                widget.onPressed?.call();
              },
            ),
          ],
        )
      ],
    );
  }
}
