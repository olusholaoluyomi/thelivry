import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/delivery/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/utils/currency_format.dart';
import 'package:thelivry_mobile_app/utils/gql_client.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/toast/toast.dart';

enum Screen { base, generated, expired }

class DeliveryPayment extends StatefulWidget {
  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer offer;
  final Query$GetDelivery$getDelivery delivery;
  final Function onPaid;
  const DeliveryPayment({
    super.key,
    required this.offer,
    required this.delivery,
    required this.onPaid,
  });

  @override
  State<DeliveryPayment> createState() => _DeliveryPaymentState();
}

class _DeliveryPaymentState extends State<DeliveryPayment> {
  // String selectedValue = "A";
  Screen _screen = Screen.base;
  bool _isloading = false;
  Query$GetDelivery$getDelivery$accounts? _paymentDetails;

  static const Duration _expiryTtl = Duration(minutes: 5);
  Timer? _countdownTimer;
  Duration _remaining = Duration.zero;

  void startCountDown([Duration? from]) {
    _countdownTimer?.cancel();
    setState(() {
      _remaining = from ?? _expiryTtl;
    });

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() {
        _remaining -= const Duration(seconds: 1);
        if (_remaining <= Duration.zero) {
          _remaining = Duration.zero;
          _screen = Screen.expired;
          t.cancel();
        }
      });
    });
  }

  String _formatDuration(Duration d) {
    final mm = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final acc = widget.delivery.accounts;
      if (acc != null && acc.isNotEmpty) {
        final v = acc[0].expiresAt;
        final exp = DateTime.tryParse(v);
        final now = DateTime.now();

        final isExpiredByTime = exp != null && !exp.isAfter(now);
        final isExpiredByStatus = acc[0].status == Enum$AccountStatus.Expired;
        final nextScreen = (isExpiredByStatus || isExpiredByTime)
            ? Screen.expired
            : Screen.generated;

        setState(() {
          _paymentDetails = acc[0];
          _screen = nextScreen;
        });

        if (_screen == Screen.generated) {
          final remaining = (exp != null) ? exp.difference(now) : _expiryTtl;
          startCountDown(remaining.isNegative ? Duration.zero : remaining);
        }
      }
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void generateAcc() async {
    setState(() => _isloading = true);
    final res = await client.mutate$GeneratePaymentDetails(
      Options$Mutation$GeneratePaymentDetails(
        variables: Variables$Mutation$GeneratePaymentDetails(
          deliveryId: widget.delivery.deliveryId,
        ),
      ),
    );
    setState(() => _isloading = false);

    if (!res.hasException) {
      final dt = res.parsedData?.generatePaymentDetails.accounts;
      if (dt != null) {
        final now = DateTime.now();
        final exp = DateTime.tryParse(dt[0].expiresAt);
        final remaining = (exp != null) ? exp.difference(now) : _expiryTtl;

        setState(() {
          _paymentDetails = Query$GetDelivery$getDelivery$accounts.fromJson(
            dt[0].toJson(),
          );
          _screen = Screen.generated;
        });
        startCountDown(remaining.isNegative ? Duration.zero : remaining);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    "Payment",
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
            Text(
              'Payment options',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
                height: 1.4,
                letterSpacing: -0.001,
                color: Colors.black,
              ),
            ),
            SizedBox(
              height: 55, // fixed height
              child: TextField(
                readOnly: true,
                decoration: InputDecoration(
                  prefixIcon: HugeIcon(
                    icon: HugeIcons.strokeRoundedCash02,
                    size: 28,
                    color: Colors.green,
                  ),

                  hintText: formatAmount(widget.offer.amount),
                  hintStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    height: 1.2,
                    letterSpacing: -0.002,
                    fontWeight: FontWeight.w600,
                  ),
                  filled: true, // enable background color
                  fillColor: const Color(0xFFEFFBEF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none, // remove border
                  ),
                ),
                style: const TextStyle(fontSize: 16), // text style for input
              ),
            ),
            // Row(
            //   children: [
            //     RadioWithText(
            //       label: "Debit card",
            //       value: "Debit card",
            //       groupValue: selectedValue,
            //       onChanged: (val) {
            //         setState(() {
            //           selectedValue = val!;
            //         });
            //       },
            //     ),
            //     SizedBox(width: 8),
            //     RadioWithText(
            //       label: "Bank transfer",
            //       value: "Bank transfer",
            //       groupValue: selectedValue,
            //       onChanged: (val) {
            //         setState(() {
            //           selectedValue = val!;
            //         });
            //       },
            //     ),
            //   ],
            // ),
            if (_screen == Screen.expired) ...[
              Divider(),
              Column(
                spacing: 10,
                children: [
                  Container(
                    height: 36,
                    width: double.infinity, // full width
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5), // 👈 grey background
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        HugeIcon(
                          icon: HugeIcons
                              .strokeRoundedInformationCircle, // 👈 use snake_case
                          size: 16,
                          color: Color(0xFF5A5E5A),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Account expired",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF5A5E5A),
                            fontSize: 14,
                            height: 1.2,
                            letterSpacing: -0.001,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: Button(
                      onPressed: generateAcc,
                      type: Type.outline,
                      side: BorderSide(color: Color(0x00000000)),
                      text: 'Generate New Account',
                      loading: _isloading,
                      disabled: _isloading,
                    ),
                  ),
                ],
              )
            ],
            if (_screen == Screen.generated && _paymentDetails != null) ...[
              Column(
                spacing: 15,
                children: [
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Bank',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 1.2,
                          letterSpacing: -0.001,
                        ),
                      ),
                      Text(
                        _paymentDetails!.bankName,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontSize: 14,
                          height: 1.2,
                          letterSpacing: 0,
                        ),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Account number',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 1.2,
                          letterSpacing: -0.001,
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          await Clipboard.setData(
                            ClipboardData(text: _paymentDetails!.accountNumber),
                          );
                          HapticFeedback.lightImpact();
                          if (!mounted) return;

                          ToastService().show(
                            context: context,
                            message: "copied!",
                            type: ToastType.success,
                          );
                        },
                        child: Row(
                          children: [
                            Text(
                              _paymentDetails!.accountNumber,
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF008000),
                                fontSize: 14,
                                height: 1.2,
                                letterSpacing: 0,
                              ),
                            ),
                            SizedBox(width: 4),
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedCopy01,
                              size: 13.3,
                              color: Colors.green,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Account name',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 1.2,
                          letterSpacing: -0.001,
                        ),
                      ),
                      Text(
                        _paymentDetails!.accountName,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 1.2,
                          letterSpacing: 0,
                        ),
                      )
                    ],
                  ),
                ],
              ),
              Container(
                height: 36,
                width: double.infinity, // full width
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color(0xFFF5F5F5), // 👈 grey background
                  borderRadius: BorderRadius.circular(12),
                ),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(
                      color: Color(0xFF5A5E5A),
                      fontSize: 12,
                      height: 1.2,
                      letterSpacing: -0.001,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      const TextSpan(text: "This account number expires in "),
                      TextSpan(
                        text: _formatDuration(_remaining),
                        style: const TextStyle(
                          height: 1.2,
                          fontSize: 12,
                          color: Color(0xFF76BC76),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Button(
                key: Key("send_money"),
                onPressed: () {
                  // TODO - remove
                  clientRefresh('').query$PaymentTest(
                    Options$Query$PaymentTest(
                      variables: Variables$Query$PaymentTest(
                        accountNumber: _paymentDetails!.accountNumber,
                        amount: widget.offer.amount,
                      ),
                    ),
                  );
                  widget.onPaid();
                },
                text: 'I have send the money',
                variant: Variant.green,
                type: Type.outline,
              ),
            ],

            if (_paymentDetails == null)
              Button(
                key: Key("generate_account"),
                onPressed: generateAcc,
                text: 'Generate Account',
                loading: _isloading,
                disabled: _isloading,
              ),
          ],
        ),
      ),
    );
  }
}
