import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
// import 'package:thelivry_mobile_app/generated/auth/queries.gql.dart';
// import 'package:thelivry_mobile_app/generated/kyc/queries.gql.dart';
// import 'package:thelivry_mobile_app/graphql/auth/index.dart';
// import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
// import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/screens/partner/home.dart';
// import 'package:thelivry_mobile_app/screens/partner/kyc.dart';
import 'package:thelivry_mobile_app/screens/partner/delivery/delivery.dart';
import 'package:thelivry_mobile_app/screens/chat/chat.dart';
import 'package:thelivry_mobile_app/screens/partner/wallet.dart';
import 'package:thelivry_mobile_app/screens/profile/profile.dart';

class PartnerHomeLayout extends ConsumerStatefulWidget {
  const PartnerHomeLayout({super.key});
  static const route = '/partner';

  @override
  ConsumerState<PartnerHomeLayout> createState() => _PartnerHomeLayoutState();
}

class _PartnerHomeLayoutState extends ConsumerState<PartnerHomeLayout> {
  final _heading = ['', 'My Deliveries', '', 'Chats', 'Profile'];

  final List<Widget> _pages = [
    PartnerHomeScreen(),
    PartnerDeliveriesScreen(),
    WalletScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    ref.read(selectedIndexProvider.notifier).set(index);
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(selectedIndexProvider);
    final user = ref.watch(userProvider);

    return Scaffold(
      appBar: selectedIndex != 0
          ? AppBar(
              title: Text(
                _heading[selectedIndex],
                style: Theme.of(context).textTheme.titleSmall,
              ),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: _onItemTapped,
        showUnselectedLabels: true,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Color(0xFF5A5E5A),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 14,
        ),
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Iconsax.home_2_copy),
            label: 'Home',
            activeIcon: Icon(Iconsax.home_2),
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.box_1_copy),
            label: 'Deliveries',
            activeIcon: Icon(Iconsax.box_1),
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.wallet_1_copy),
            label: 'Wallet',
            activeIcon: Icon(Iconsax.box_1),
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.messages_copy),
            label: 'Messages',
            activeIcon: Icon(Iconsax.messages_1),
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 15,
              backgroundColor: Color(0xFFF5F5F5),
              child: user == null
                  ? Text('')
                  : Text(
                      '${user.firstName.split('')[0]}${user.lastName.split('')[0]}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
            ),
            label: 'Me',
          )
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: _pages,
      ),
    );
  }
}
