import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hugeicons/hugeicons.dart';

class PackageItem extends StatelessWidget {
  final String quantity;
  final String description;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final void Function()? onTap;

  const PackageItem({
    super.key,
    required this.quantity,
    required this.description,
    this.onEdit,
    this.onDelete,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(12);

    return ClipRRect(
      borderRadius: borderRadius,
      child: Slidable(
        key: ValueKey(description),
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          extentRatio: 0.26, // space for 2 compact icons
          children: [
            CustomSlidableAction(
              onPressed: (_) async {
                Slidable.of(context)?.close();
                onEdit?.call();
              },
              autoClose: true,
              backgroundColor: Colors.transparent,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedEdit02,
                  color: const Color(0xFF7D827D),
                  size: 20,
                ),
              ),
            ),
            SlidableAction(
              onPressed: (_) {
                Slidable.of(context)?.close();
                onDelete?.call();
              },
              autoClose: true,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
              backgroundColor: Colors.transparent,
              foregroundColor: const Color(0xFF9AA09A),
              icon: Icons.close,
            ),
          ],
        ),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFE5E6E5), width: 1),
              borderRadius: borderRadius,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A5A5E5A),
                  offset: Offset(0, 6),
                  blurRadius: 8,
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  quantity,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    description,
                    softWrap: true,
                    overflow: TextOverflow.visible,
                    style: const TextStyle(fontSize: 14, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
