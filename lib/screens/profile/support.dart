import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/screens/profile/chat_support.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:url_launcher/url_launcher.dart';

class Support {
  final Widget icon;
  final bool link;
  final String heading;
  final VoidCallback onTap;

  Support({
    required this.icon,
    required this.heading,
    required this.onTap,
    this.link = true,
  });
}

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});
  static const route = '/support';

  Future<void> openSocialLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Support> lists = [
      Support(
        icon: Icon(
          Iconsax.messages_3_copy,
          size: 22,
          color: Color(0xFF7D827D),
        ),
        heading: "Chat support",
        onTap: () {
          Navigator.pushNamed(context, ChatSupportScreen.route);
        },
        link: false,
      ),
      Support(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedMail01,
          size: 22,
          color: Color(0xFF7D827D),
        ),
        heading: "Send email",
        onTap: () async {
          final Uri emailLaunchUri = Uri(
            scheme: 'mailto',
            path: 'thelivryengineering@gmail.com',
          );

          if (!await launchUrl(emailLaunchUri)) {
            throw 'Could not launch email app';
          }
        },
      ),
      Support(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedTwitter,
          size: 22,
          color: Color(0xFF7D827D),
        ),
        heading: "Twitter",
        onTap: () {
          openSocialLink("https://x.com/pherwerzz");
        },
      ),
      Support(
        icon: Icon(
          Iconsax.instagram_copy,
          size: 22,
          color: Color(0xFF7D827D),
        ),
        heading: "Instagram",
        onTap: () {},
      ),
      Support(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedFacebook02,
          size: 22,
          color: Color(0xFF7D827D),
        ),
        heading: "Facebook",
        onTap: () {},
      ),
    ];

    return Scaffold(
      appBar: AppBarWithTitle(title: 'Support'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 30),
            child: Column(
              spacing: 12,
              children: lists.map((el) {
                return GestureDetector(
                  onTap: el.onTap,
                  child: SizedBox(
                    height: 44,
                    width: double.infinity,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 12,
                          children: [
                            el.icon,
                            Text(
                              el.heading,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    color: Color(0xFF1A1A1A),
                                  ),
                            ),
                          ],
                        ),
                        if (el.link)
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedArrowUpRight01,
                            size: 22,
                            color: Color(0xFFCBCDCB),
                          ),
                        if (!el.link)
                          Icon(
                            Icons.chevron_right,
                            size: 22,
                            color: Color(0xFFCBCDCB),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            )),
      ),
    );
  }
}
