import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/notification_provider.dart';

class FooterNavBar extends StatefulWidget {
  final int selectedIndex;
  final BuildContext context;

  const FooterNavBar({
    super.key,
    required this.selectedIndex,
    required this.context,
  });

  @override
  _FooterNavBarState createState() => _FooterNavBarState();
}

class _FooterNavBarState extends State<FooterNavBar> {
  @override
  Widget build(BuildContext context) {
    final iconColor = Color(0xFFFFFFFF);
    final selectedColor = Color(0xFF1EC6FF);
    String? currentRoute = ModalRoute.of(widget.context)?.settings.name;

    void navigateWithoutAnimation(String routeName) {
      // Call notification count provider when switching pages
      try {
        Provider.of<NotificationProvider>(context, listen: false).fetchCount();
      } catch (_) {}
      Navigator.pushReplacementNamed(widget.context, routeName);
    }

    List<Widget> navItems = [
      GestureDetector(
        onTap: () {
          if (currentRoute != '/dashboard') {
            navigateWithoutAnimation('/dashboard');
          }
        },
        child: Icon(
          Icons.home_outlined,
          color: widget.selectedIndex == 0 ? selectedColor : iconColor,
          size: 32,
        ),
      ),
      GestureDetector(
        onTap: () {
          if (currentRoute != '/scheduleJobs') {
            navigateWithoutAnimation('/scheduleJobs');
          }
        },
        child: Icon(
          Icons.calendar_month,
          color: widget.selectedIndex == 1 ? selectedColor : iconColor,
          size: 32,
        ),
      ),
      GestureDetector(
        onTap: () {
          if (currentRoute != '/payments') {
            navigateWithoutAnimation('/payments');
          }
        },
        child: Icon(
          Icons.payments_outlined,
          color: widget.selectedIndex == 2 ? selectedColor : iconColor,
          size: 32,
        ),
      ),
      GestureDetector(
        onTap: () {
          if (currentRoute != '/onewash') {
            navigateWithoutAnimation('/onewash');
          }
        },
        child: Icon(
          Icons.local_car_wash,
          color: widget.selectedIndex == 3 ? selectedColor : iconColor,
          size: 32,
        ),
      ),
      GestureDetector(
        onTap: () {
          if (currentRoute != '/history') {
            navigateWithoutAnimation('/history');
          }
        },
        child: Icon(
          Icons.history,
          color: widget.selectedIndex == 4 ? selectedColor : iconColor,
          size: 32,
        ),
      ),
    ];

    return Container(
      color: Color(0xFF312F67),
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: navItems,
      ),
    );
  }
}
