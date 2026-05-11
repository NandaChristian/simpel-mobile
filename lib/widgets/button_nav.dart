import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';

class NavItem {
  final IconData icon;
  final String label;

  NavItem({required this.icon, required this.label});
}

class ButtonNav extends StatefulWidget {
  final List<NavItem> items;
  final Function(int)? onItemSelected;
  final int initialSelectedIndex;
  final Color? activeColor;
  final Color? activeTextColor;
  final Color? activeIconColor;
  final Color? activeCircleColor;
  final Color? inactiveBorderColor;
  final Color? inactiveTextColor;
  final Color? inactiveBackgroundColor;
  final Color? inactiveCircleColor;
  final Color? inactiveIcon;

  const ButtonNav({
    super.key,
    required this.items,
    this.onItemSelected,
    this.initialSelectedIndex = 0,
    this.activeColor,
    this.activeTextColor,
    this.activeIconColor,
    this.activeCircleColor,
    this.inactiveBorderColor,
    this.inactiveCircleColor,
    this.inactiveTextColor,
    this.inactiveBackgroundColor,
    this.inactiveIcon, required int selectedIndex,
  });

  @override
  State<ButtonNav> createState() => _ButtonNavState();
}

class _ButtonNavState extends State<ButtonNav> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialSelectedIndex;
  }

  @override
  void didUpdateWidget(ButtonNav oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSelectedIndex != oldWidget.initialSelectedIndex) {
      selectedIndex = widget.initialSelectedIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeColor = widget.activeColor ?? AppColors.primary;
    final activeTextColor = widget.activeTextColor ?? AppColors.white;
    final activeIconColor = widget.activeIconColor ?? AppColors.primary;
    final activeCircleColor = widget.activeCircleColor ?? AppColors.white;
    final inactiveBorderColor = widget.inactiveBorderColor ?? AppColors.white;
    final inactiveTextColor = widget.inactiveTextColor ?? AppColors.black;
    final inactiveBackgroundColor = widget.inactiveBackgroundColor ?? AppColors.white;
    final inactiveCircleColor = widget.inactiveCircleColor ?? AppColors.primary;
    final inactiveIcon = widget.inactiveIcon ?? AppColors.white;


    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: widget.items.length,
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          final item = widget.items[index];

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                  widget.onItemSelected?.call(index);
                },
                borderRadius: BorderRadius.circular(25),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? activeColor : inactiveBackgroundColor,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: isSelected ? activeColor : inactiveBorderColor,
                      width: 1,
                    ),
                    boxShadow: isSelected
                        ? null
                        : [
                            BoxShadow(
                              color: AppColors.black.withOpacity(0.08),
                              blurRadius: 8,
                              offset: const Offset(2, 0),
                              spreadRadius: 0,
                            ),
                          ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: isSelected ? activeCircleColor : inactiveCircleColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.icon,
                          size: 16,
                          color: isSelected
                              ? activeIconColor
                              : inactiveIcon,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.label,
                        style: TextStyle(
                          color: isSelected
                              ? activeTextColor
                              : inactiveTextColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
