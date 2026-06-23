import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/package_delivery.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/shop_and_deliver.dart';
import 'package:thelivry_mobile_app/widgets/delivery/delivery_button_card.dart';

class RequestDelivery extends ConsumerStatefulWidget {
  const RequestDelivery({super.key});

  @override
  ConsumerState<RequestDelivery> createState() => _RequestDeliveryState();
}

class _RequestDeliveryState extends ConsumerState<RequestDelivery> {
  bool _pDelivery = false;
  bool _sDelivery = false;

  @override
  Widget build(BuildContext context) {
    final delivery = ref.watch(deliveryProvider.notifier);
    return Container(
      padding: const EdgeInsets.only(top: 10, left: 20, right: 20, bottom: 48),
      width: double.infinity,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        alignment: Alignment.topCenter,
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                if (_pDelivery && !_sDelivery)
                  PackageDelivery(
                    onTap: () {
                      setState(() {
                        _pDelivery = false;
                        _sDelivery = false;
                      });
                    },
                  ),
                if (_sDelivery && !_pDelivery)
                  ShopAndDelivery(
                    onTap: () {
                      setState(() {
                        _pDelivery = false;
                        _sDelivery = false;
                      });
                    },
                  ),
                if (!_pDelivery && !_sDelivery)
                  Column(
                    spacing: 20,
                    children: [
                      Text(
                        "What do you want today?",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                          height: 1.4,
                          letterSpacing: -0.001,
                        ),
                      ),
                      Column(
                        spacing: 15,
                        children: [
                          DeliveryButtonCard(
                            onTap: () {
                              delivery.set(Input$CreateDeliveryInput(
                                type: Enum$DeliveryType.PackageDelivery,
                                dropOff: Input$LocationInput(
                                  address: '',
                                  coordinates: [],
                                ),
                              ));
                              setState(() {
                                _pDelivery = true;
                                _sDelivery = false;
                              });
                            },
                            title: 'Package delivery',
                            subtitle: 'Quick delivery to and from any location',
                          ),
                          DeliveryButtonCard(
                            onTap: () {
                              delivery.set(Input$CreateDeliveryInput(
                                  type: Enum$DeliveryType.ShopAndDeliver,
                                  dropOff: Input$LocationInput(
                                    address: '',
                                    coordinates: [],
                                  ),
                                  stops: [
                                    Input$StopInput(
                                      items: [
                                        Input$ItemInput(name: '', quantity: 0)
                                      ],
                                      location: Input$LocationInput(
                                        address: '',
                                        coordinates: [],
                                      ),
                                    ),
                                  ]));
                              setState(() {
                                _pDelivery = false;
                                _sDelivery = true;
                              });
                            },
                            title: 'Shop and Deliver',
                            subtitle:
                                "Need something from a store? We'll buy and bring it to your preferred location",
                          ),
                        ],
                      )
                    ],
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
