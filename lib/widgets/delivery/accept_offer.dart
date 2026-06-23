import 'dart:async';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:thelivry_mobile_app/generated/offer/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/utils/time_format.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/rider_card.dart';

class AcceptOffer extends StatefulWidget {
  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer offer;
  const AcceptOffer({super.key, required this.offer});

  @override
  State<AcceptOffer> createState() => _AcceptOfferState();
}

class _AcceptOfferState extends State<AcceptOffer> {
  bool _isloading = false;

  // static const Duration _total = Duration(minutes: 5);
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

  @override
  Widget build(BuildContext context) {
    final percent = (_remainingSeconds / negotiationTime.inSeconds)
        .clamp(0.0, 1.0)
        .toDouble();

    return Container(
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    "Accept offer",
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
            RiderCard(
              offer: widget.offer,
              showActions: false,
              // newOffer: _newOffer,
            ),
            Button(
              onPressed: () async {
                setState(() => _isloading = true);
                final res = await client.mutate$AcceptOfferUser(
                  Options$Mutation$AcceptOfferUser(
                    variables: Variables$Mutation$AcceptOfferUser(
                      acceptOfferUserId: widget.offer.id,
                    ),
                  ),
                );
                setState(() {
                  _isloading = false;
                });
                if (!res.hasException) {
                  if (mounted) Navigator.pop(context);
                }
                // generate payment details
              },
              text: 'Accept offer',
              type: Type.solid,
              loading: _isloading,
              disabled: _isloading,
            ),
            Button(
              text: "Send Counter Offer",
              type: Type.outline,
              side: BorderSide(color: Color(0x00FFFFFF)),
              onPressed: () {
                setState(() {
                  // _newOffer = false;
                  // _offerSent = false;
                });
              },
            ),
            Center(
              child: CircularPercentIndicator(
                radius: 16.0,
                lineWidth: 3.0,
                percent: percent,
                center: Text(
                  formatMmSs(_remainingSeconds),
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                progressColor: Colors.green,
                backgroundColor: Colors.green.withValues(alpha: 0.2),
                circularStrokeCap: CircularStrokeCap.round,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
