import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/delivery.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/map/select_location.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/dual_input_row.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/stop_indicator_with_text.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';

class ItemsDescription extends ConsumerStatefulWidget {
  const ItemsDescription({
    super.key,
    this.onPressed,
    this.onClose,
    this.onChangeIndex,
    required this.index,
  });
  final int index;
  final void Function()? onPressed;
  final void Function(int idx)? onChangeIndex;
  final void Function()? onClose;
  @override
  ConsumerState<ItemsDescription> createState() => _ItemsDescriptionState();
}

class _ItemsDescriptionState extends ConsumerState<ItemsDescription> {
  final _formKey = GlobalKey<FormState>();
  Input$StopInput stop = Input$StopInput(
    location: Input$LocationInput(address: '', coordinates: []),
    items: [Input$ItemInput(name: '', quantity: 0)],
  );

  @override
  void initState() {
    super.initState();
    stop = ref.read(deliveryProvider)!.stops![widget.index];
  }

  @override
  Widget build(BuildContext context) {
    final delivery = ref.watch(deliveryProvider);
    final setDelivery = ref.watch(deliveryProvider.notifier);

    return SizedBox(
      child: Column(
        spacing: 30,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Expanded(
                child: Text(
                  "Where are you buying?",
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
                onTap: () => widget.onClose?.call(),
                child: const Icon(Icons.close, size: 20),
              ),
            ],
          ),
          Form(
            key: _formKey,
            child: Column(
              spacing: 20,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SelectLocation(
                          onLocationSelect: (location, coordinates) {
                            setState(() {
                              stop = stop.copyWith(
                                location: Input$LocationInput(
                                  address: location,
                                  coordinates: coordinates,
                                ),
                              );
                            });
                          },
                        ),
                      ),
                    );
                  },
                  child: StopIndicatorWithText(
                    number: widget.index + 1,
                    label: stop.location.address != ''
                        ? stop.location.address
                        : "select location",
                  ),
                ),
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Items list',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 1.4,
                        letterSpacing: -0.001,
                      ),
                    ),
                    ...stop.items.asMap().entries.map((el) {
                      return DualInputRow(
                        firstHint: 'Qty',
                        secondHint: 'Item 1',
                        initialValueQty: el.value.quantity > 0
                            ? el.value.quantity.toStringAsFixed(0)
                            : null,
                        initialValueItm: el.value.name,
                        onSavedQty: (value) {
                          setState(() {
                            List<Input$ItemInput> itm = [...stop.items];
                            itm[el.key] = Input$ItemInput(
                              quantity: double.parse(value ?? '0'),
                              name: itm[el.key].name,
                            );
                            stop = stop.copyWith(items: itm);
                          });
                        },
                        onSavedItm: (value) {
                          setState(() {
                            List<Input$ItemInput> itm = [...stop.items];
                            itm[el.key] = Input$ItemInput(
                              quantity: itm[el.key].quantity,
                              name: value ?? '',
                            );
                            stop = stop.copyWith(items: itm);
                          });
                        },
                      );
                    }),
                  ],
                ),
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Additional note',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 1.4,
                        letterSpacing: -0.001,
                      ),
                    ),
                    Input(
                      maxLines: 4,
                      initialValue: stop.instruction,
                      onChanged: (value) {
                        setState(() {
                          stop = stop.copyWith(instruction: value);
                        });
                      },
                    ),
                  ],
                ),
                Column(
                  children: [
                    if (stop.items.length < 4)
                      Button(
                        text: 'Add items',
                        variant: Variant.white,
                        type: Type.outline,
                        side: const BorderSide(color: Color(0x00FFFFFF)),
                        onPressed: () {
                          setState(() {
                            stop = stop.copyWith(
                              items: [
                                ...stop.items,
                                Input$ItemInput(name: '', quantity: 0)
                              ],
                            );
                          });
                        },
                      ),
                    Button(
                      text: (widget.index + 1) == delivery!.stops!.length
                          ? 'Continue'
                          : 'Next Stop',
                      onPressed: () {
                        if (stop.location.address == '') {
                          return ToastService().show(
                            context: context,
                            message: 'Add a location',
                            type: ToastType.error,
                          );
                        }

                        FocusScope.of(context).requestFocus(FocusNode());
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          List<Input$StopInput> st = [
                            ...(delivery.stops ?? [])
                          ];
                          st.replaceRange(
                            widget.index,
                            widget.index + 1,
                            [stop],
                          );
                          setDelivery.set(
                            delivery.copyWith(
                              stops: st,
                            ),
                          );

                          if ((widget.index + 1) < delivery.stops!.length) {
                            widget.onChangeIndex?.call(widget.index + 1);
                          } else {
                            widget.onPressed?.call();
                          }
                        }
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
