import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/receipient_information.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/delivery_info.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/items_description.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

enum Screen {
  base,
  itemDescription,
  recipientInfo,
  packageDelivery,
}

class ShopAndDelivery extends ConsumerStatefulWidget {
  final void Function()? onTap;
  const ShopAndDelivery({super.key, this.onTap});

  @override
  ConsumerState<ShopAndDelivery> createState() => _ShopAndDeliveryState();
}

class _ShopAndDeliveryState extends ConsumerState<ShopAndDelivery> {
  Screen _screen = Screen.base;
  int index = 0;

  @override
  Widget build(BuildContext context) {
    if (_screen == Screen.packageDelivery) {
      return DeliveryInformation(
        onTap: () {
          setState(() {
            _screen = Screen.base;
          });
        },
      );
    }

    if (_screen == Screen.itemDescription) {
      return ItemsDescription(
        key: ValueKey(index),
        index: index,
        onPressed: () => setState(() => _screen = Screen.packageDelivery),
        onChangeIndex: (idx) => setState(() => index = idx),
        onClose: () => setState(() {
          _screen = Screen.base;
          index = 0;
        }),
      );
    }

    if (_screen == Screen.recipientInfo) {
      return PackageReceipientInformation(
        onPressed: () {
          setState(() {
            _screen = Screen.recipientInfo;
          });
        },
      );
    }

    final delivery = ref.watch(deliveryProvider);
    final setDelivery = ref.watch(deliveryProvider.notifier);

    final List<GestureDetector> cards = <GestureDetector>[
      for (int i = 0; i < delivery!.stops!.length; i += 1)
        GestureDetector(
          key: Key('$i'),
          onTap: () {
            setState(() {
              index = i;
              _screen = Screen.itemDescription;
            });
          },
          child: Slidable(
            endActionPane: ActionPane(
              motion: const ScrollMotion(),
              extentRatio: 0.2,
              children: [
                IconButton(
                  icon: const HugeIcon(
                      icon: HugeIcons.strokeRoundedCancel01,
                      size: 20,
                      color: Color(0xFF5A5E5A)),
                  onPressed: () {
                    List<Input$StopInput> nd = [...(delivery.stops ?? [])];
                    nd.removeAt(i);
                    setDelivery.set(delivery.copyWith(stops: nd));
                  },
                ),
              ],
            ),
            child: Container(
              padding: EdgeInsets.all(16),
              margin: EdgeInsets.only(bottom: 5),
              decoration: BoxDecoration(
                color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: Text(
                      delivery.stops![i].location.address.trim() != ''
                          ? delivery.stops![i].location.address
                          : "stop ${i + 1}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color:
                              delivery.stops![i].location.address.trim() != ''
                                  ? Color(0xFF5A5E5A)
                                  : Color(0xFFA7AAA7)),
                    ),
                  ),
                  const HugeIcon(
                    size: 20,
                    color: Color(0xFF5A5E5A),
                    icon: HugeIcons.strokeRoundedMenu09,
                  ),
                ],
              ),
            ),
          ),
        ),
    ];

    Widget proxyDecorator(Widget child, int i, Animation<double> animation) {
      return AnimatedBuilder(
        animation: animation,
        builder: (BuildContext context, Widget? child) {
          final double animValue = Curves.easeInOut.transform(animation.value);
          final double elevation = lerpDouble(1, 6, animValue)!;
          final double scale = lerpDouble(1, 1.02, animValue)!;
          return Transform.scale(
            scale: scale,
            child: Card(
              elevation: elevation,
              child: cards[i],
            ),
          );
        },
        child: child,
      );
    }

    return Column(
      spacing: 30,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Expanded(
              child: Text(
                "Where do you want to shop?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.2,
                  letterSpacing: -0.002,
                ),
              ),
            ),
            GestureDetector(
              onTap: widget.onTap,
              child: const Icon(Icons.close, size: 20),
            ),
          ],
        ),
        ReorderableListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          proxyDecorator: proxyDecorator,
          onReorder: (int oldIndex, int newIndex) {
            if (oldIndex < newIndex) {
              newIndex -= 1;
            }
            List<Input$StopInput> nd = [...(delivery.stops ?? [])];
            final item = nd.removeAt(oldIndex);
            nd.insert(newIndex, item);
            setDelivery.set(delivery.copyWith(stops: nd));
          },
          children: cards,
        ),
        Column(
          children: [
            if (delivery.stops!.length < 4)
              Button(
                text: 'Add stop',
                variant: Variant.white,
                type: Type.outline,
                side: const BorderSide(color: Color(0x00FFFFFF)),
                onPressed: () {
                  setDelivery.set(
                    delivery.copyWith(
                      stops: [
                        ...(delivery.stops) ?? [],
                        Input$StopInput(
                          items: [Input$ItemInput(name: '', quantity: 0)],
                          location: Input$LocationInput(
                            address: '',
                            coordinates: [],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            Button(
              text: 'Next',
              onPressed: () {
                setState(() {
                  _screen = Screen.packageDelivery;
                });
              },
            )
          ],
        ),
      ],
    );
  }
}
