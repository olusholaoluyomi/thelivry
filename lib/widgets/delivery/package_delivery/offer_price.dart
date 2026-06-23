import 'dart:async';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:thelivry_mobile_app/generated/offer/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/utils/time_format.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/rider_card.dart';

class OfferPrice extends StatefulWidget {
  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer offer;
  const OfferPrice({super.key, required this.offer});

  @override
  State<OfferPrice> createState() => _OfferPriceState();
}

class _OfferPriceState extends State<OfferPrice> {
  // bool _offerSent = true;
  // bool _newOffer = true;

  // DeclineOffer() - decline offerscreen

  String _amount = '';
  bool _isLoading = false;

  // Countdown based on offeredAt
  late DateTime _deadline;
  int _remainingSeconds = negotiationTime.inSeconds;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    final offeredAt = _extractOfferedAt();
    _deadline = offeredAt.add(negotiationTime);
    _startTimer();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  DateTime _extractOfferedAt() {
    try {
      // Support either DateTime or String from generated models
      final dyn = widget.offer as dynamic;
      final v = (dyn.offeredAt ?? dyn.createdAt);
      if (v is DateTime) return v.toLocal();
      if (v is String) return DateTime.tryParse(v)?.toLocal() ?? DateTime.now();
    } catch (_) {}
    return DateTime.now();
  }

  void _startTimer() {
    _tick();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    final now = DateTime.now();
    final remaining = _deadline.difference(now).inSeconds;
    if (!mounted) return;

    if (remaining <= 0) {
      _ticker?.cancel();
      setState(() => _remainingSeconds = 0);
      // Close the modal when time is up
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      });
    } else {
      setState(() => _remainingSeconds = remaining);
    }
  }

  void _handleOffer() async {
    if (_amount.trim() != '') {
      setState(() {
        _isLoading = true;
      });

      final res = await client.mutate$UpdateOfferPriceUser(
        Options$Mutation$UpdateOfferPriceUser(
          variables: Variables$Mutation$UpdateOfferPriceUser(
            price: _amount,
            updateOfferPriceUserId: widget.offer.id,
          ),
        ),
      );
      setState(() {
        _isLoading = false;
      });

      if (!res.hasException) {
        if (mounted) Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final percent = (_remainingSeconds / negotiationTime.inSeconds)
        .clamp(0.0, 1.0)
        .toDouble();

    return Container(
      padding: EdgeInsets.only(
          top: 24,
          left: 20,
          right: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 48),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),

            /// Title and close button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Expanded(
                  child: Text(
                    "Offer your price",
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
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 20),

            /// Rider card

            Column(
              spacing: 16,
              children: [
                Column(
                  spacing: 12,
                  children: [
                    RiderCard(
                      offer: widget.offer,
                      showActions: false,
                      // newOffer: _newOffer,
                    ),
                    // if (!_newOffer)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          // _offerSent ? 'Your offer' :
                          'Enter your price offer',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: const Color(0xFF2A2C2A),
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        CircularPercentIndicator(
                          radius: 16.0,
                          lineWidth: 3.0,
                          percent: percent,
                          center: Text(
                            formatMmSs(_remainingSeconds),
                            style: const TextStyle(
                              fontSize: 10,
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
                    // if (_offerSent && !_newOffer) ...[
                    //   Container(
                    //     width: double.infinity,
                    //     padding: const EdgeInsets.all(16),
                    //     decoration: BoxDecoration(
                    //       color: Colors.green.withValues(alpha: 0.08),
                    //       borderRadius: BorderRadius.circular(12),
                    //     ),
                    //     child: const Center(
                    //       child: Text(
                    //         '₦3,100',
                    //         style: TextStyle(
                    //           fontSize: 24,
                    //           fontWeight: FontWeight.w700,
                    //           color: Color(0xFF1A1A1A),
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    //   Container(
                    //     width: double.infinity,
                    //     padding: const EdgeInsets.symmetric(
                    //         horizontal: 16, vertical: 12),
                    //     decoration: BoxDecoration(
                    //       color: const Color(0xFFF0F1F0),
                    //       borderRadius: BorderRadius.circular(12),
                    //     ),
                    //     child: Text(
                    //       'Waiting for rider’s new offer, this won’t take long',
                    //       textAlign: TextAlign.center,
                    //       style:
                    //           Theme.of(context).textTheme.bodyMedium!.copyWith(
                    //                 color: Color(0xFF7D827D),
                    //               ),
                    //     ),
                    //   )
                    // ],
                    // if (!_offerSent && !_newOffer)
                    TextField(
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: false),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A1A),
                      ),
                      onChanged: (value) {
                        _amount = value;
                      },
                      decoration: InputDecoration(
                        hintText: '2,900 - 3,200',
                        hintStyle: const TextStyle(
                          color: Color(0xFFA7AAA7),
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF6F7F6),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    //   if (_newOffer) ...[
                    //     Button(
                    //       text: "Accept Offer",
                    //       onPressed: () {
                    //         // ref.read(isPartnerNegotiating.notifier).state = false;
                    //       },
                    //     ),
                    //     Button(
                    //       text: "Send Counter Offer",
                    //       type: Type.outline,
                    //       side: BorderSide(color: Color(0x00FFFFFF)),
                    //       onPressed: () {
                    //         setState(() {
                    //           _newOffer = false;
                    //           _offerSent = false;
                    //         });
                    //       },
                    //     ),
                    //     CircularPercentIndicator(
                    //       radius: 16.0,
                    //       lineWidth: 3.0,
                    //       percent: 25 / 60,
                    //       center: const Text(
                    //         '0:25',
                    //         style: TextStyle(
                    //           fontSize: 10,
                    //           color: Colors.green,
                    //           fontWeight: FontWeight.w600,
                    //         ),
                    //       ),
                    //       progressColor: Colors.green,
                    //       backgroundColor: Colors.green.withValues(alpha: 0.2),
                    //       circularStrokeCap: CircularStrokeCap.round,
                    //     ),
                    //   ]
                  ],
                ),
                Button(
                  text: 'Update Offer',
                  loading: _isLoading,
                  disabled: _isLoading,
                  onPressed: () {
                    _handleOffer();
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
