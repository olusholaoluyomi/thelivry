import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/widgets/map/select_location.dart';

class LocationPicker extends StatelessWidget {
  final String placeHolder;
  final String? value;
  final Function(String address, List<double> coordinates) onLocationSelect;
  const LocationPicker({
    super.key,
    required this.onLocationSelect,
    required this.placeHolder,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SelectLocation(
              onLocationSelect: onLocationSelect,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: Text(
                value != null && value?.trim() != '' ? value! : placeHolder,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: value != null && value?.trim() != ''
                        ? Color(0xFF5A5E5A)
                        : Color(0xFFA7AAA7)),
              ),
            ),
            const HugeIcon(
              size: 20,
              color: Color(0xFF5A5E5A),
              icon: HugeIcons.strokeRoundedLocation01,
            ),
          ],
        ),
      ),
    );
  }
}
