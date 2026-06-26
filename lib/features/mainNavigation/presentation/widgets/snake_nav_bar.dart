import 'package:flutter/material.dart';

class SnakeNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final List<IconData> items;

  const SnakeNavBar({super.key, 
    required this.selectedIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const double barHeight = 56;
    const double circleSize = 44;

    return Container(
      height: barHeight,
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: scheme.outline),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double totalWidth = constraints.maxWidth;
          final double sectionWidth = totalWidth / items.length;
          final double circleLeft =
              sectionWidth * selectedIndex + (sectionWidth - circleSize) / 2;

          return Stack(
            alignment: Alignment.center,
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                left: circleLeft,
                top: (barHeight - circleSize) / 2,
                child: Container(
                  width: circleSize,
                  height: circleSize,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(items.length, (index) {
                  final isActive = index == selectedIndex;
                  return GestureDetector(
                    onTap: () => onTap(index),
                    behavior: HitTestBehavior.opaque,
                    child: SizedBox(
                      width: sectionWidth,
                      height: barHeight,
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Icon(
                            items[index],
                            key: ValueKey(isActive),
                            size: 22,
                            color: isActive
                                ? scheme.onPrimary
                                : scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }
}