import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/content_card.dart';
import 'package:thelivry_mobile_app/widgets/delivery/location_info_row.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/package_details.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/utils.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_item.dart';

enum Screen { base, packageDetail }

class ConfirmDeliveryDetails extends ConsumerStatefulWidget {
  const ConfirmDeliveryDetails({
    super.key,
    this.onPressed,
    this.onClose,
  });
  final void Function()? onPressed;
  final void Function()? onClose;

  @override
  ConsumerState<ConfirmDeliveryDetails> createState() =>
      _ConfirmDeliveryDetailsState();
}

class _ConfirmDeliveryDetailsState
    extends ConsumerState<ConfirmDeliveryDetails> {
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

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  "Confirm delivery details",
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
                onTap: () => widget.onClose,
                child: const Icon(Icons.close, size: 20),
              ),
            ],
          ),
          Column(
            spacing: 10,
            children: [
              LocationInfoRow(
                leadingIcon: Icons.location_on,
                pickupLabel: 'Pickup location',
                pickupAddress: delivery?.pickUp?.address ?? '',
                deliveryLabel: 'Delivery location',
                deliveryAddress: delivery?.dropOff.address ?? '',
                onEdit: () {
                  widget.onClose?.call();
                },
              ),
              if (delivery?.recipient != null)
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Receipient details',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Color(0xFF7D827D),
                          height: 1.4,
                          letterSpacing: -0.001),
                    ),
                    ContactCard(
                      name: delivery?.recipient?.name ?? '',
                      phone: delivery?.recipient?.phoneNumber ?? '',
                    ),
                  ],
                ),
              Column(
                // spacing: 1,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Package Information',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Color(0xFF7D827D),
                      height: 1.4,
                      letterSpacing: -0.001,
                    ),
                  ),
                  Column(
                    children: delivery?.packages?.asMap().entries.map((el) {
                          final index = el.key;
                          return PackageItem(
                            key: ValueKey(index),
                            quantity:
                                "${el.value.quantity.toStringAsFixed(0)}X",
                            description:
                                '${el.value.condition != null ? "${condition[el.value.condition]}" : ''} ${el.value.name}, ${el.value.estimatedWeight != null ? "estimated to be ${el.value.estimatedWeight!.toStringAsFixed(0)}kg and" : ''} ${dimensions[el.value.dimension]} dimension',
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
                ],
              ),
              Button(text: 'Book delivery', onPressed: widget.onPressed),
            ],
          )
        ],
      ),
    );
  }
}
