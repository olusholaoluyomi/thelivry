import 'package:flutter/material.dart';

class AppBarWithTitle extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? leading;
  final Widget? leadingIcon;
  final List<Widget>? actions;

  const AppBarWithTitle({
    super.key,
    this.title,
    this.leading,
    this.leadingIcon,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title != null
          ? Text(
              title!,
              style: Theme.of(context).textTheme.titleSmall,
            )
          : null,
      leading: Navigator.canPop(context)
          ? Container(
              padding: EdgeInsets.only(left: 10),
              child: Ink(
                height: 40,
                width: 40,
                decoration: const ShapeDecoration(
                  shape: CircleBorder(),
                  color: Colors.white,
                ),
                child: IconButton(
                  icon: leadingIcon ??
                      Icon(
                        Icons.arrow_back_ios_new,
                        size: 15,
                      ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            )
          : leading,
      actions: actions,
      elevation: 0,
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
