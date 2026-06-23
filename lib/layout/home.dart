import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/providers/cached_address.dart';
// import 'package:thelivry_mobile_app/generated/auth/queries.gql.dart';
// import 'package:thelivry_mobile_app/graphql/auth/index.dart';
// import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
// import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/screens/user/home.dart';
import 'package:thelivry_mobile_app/screens/chat/chat.dart';
import 'package:thelivry_mobile_app/screens/user/deliveries.dart';
import 'package:thelivry_mobile_app/screens/user/notification.dart';
import 'package:thelivry_mobile_app/screens/profile/profile.dart';
import 'package:thelivry_mobile_app/widgets/map/select_location.dart';

class HomeLayout extends ConsumerStatefulWidget {
  const HomeLayout({super.key});
  static const route = '/home';

  @override
  ConsumerState<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends ConsumerState<HomeLayout> {
  final _heading = ['', 'Deliveries', 'Chats', 'Profile'];

  final List<Widget> _pages = [
    HomeScreen(),
    DeliveriesScreen(),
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
      appBar: AppBar(
        leadingWidth: 264,
        leading: selectedIndex == 0
            ? GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SelectLocation(
                        onLocationSelect: (addrr, coord) {
                          final add = ref.read(currentAddressProvider.notifier);
                          add.saveNew(
                            SavedAddress(
                              address: addrr,
                              coordinates: coord,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 40,
                  padding: EdgeInsets.only(left: 10),
                  child: Row(
                    spacing: 10,
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Color(0xFFEFFBEF),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            Icons.location_pin,
                            size: 20,
                            color: Color(0xFF008000),
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user == null
                                ? ''
                                : '${user.firstName} ${user.lastName}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(color: Color(0xFF7D827D)),
                            maxLines: 1,
                          ),
                          SizedBox(
                            width: 200,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    ref.read(currentAddressProvider)?.address ??
                                        'set an address',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(
                                          color: Color(0xFF1A1A1A),
                                          fontWeight: FontWeight.w500,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Color(0xFFA7AAA7),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            : null,
        title: selectedIndex != 0
            ? Text(
                _heading[selectedIndex],
                style: Theme.of(context).textTheme.titleSmall,
              )
            : null,
        actions: [
          if (selectedIndex == 0)
            Container(
              padding: EdgeInsets.only(right: 10),
              child: Ink(
                height: 40,
                width: 40,
                decoration: const ShapeDecoration(
                  color: Color(0xFFF5F5F5),
                  shape: CircleBorder(),
                ),
                child: IconButton(
                  icon: const Icon(Icons.notifications_outlined),
                  iconSize: 20,
                  onPressed: () {
                    Navigator.of(context).pushNamed(NotificationScreen.route);
                  },
                ),
              ),
            ),
        ],
      ),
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
            icon: Icon(Iconsax.messages_copy),
            label: 'Chats',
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
