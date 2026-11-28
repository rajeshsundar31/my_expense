import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

/// Describes one tab in [LiquidGlassNavBar].
class LiquidNavItem {
  const LiquidNavItem({
    required this.icon,
    required this.label,
    IconData? activeIcon,
  }) : activeIcon = activeIcon ?? icon;

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// An iOS-style floating bottom navigation bar built with LiquidGlass.
///
/// Requirements:
///  * Impeller must be enabled (default on iOS; use `--enable-impeller`
///    on Android). It will not render correctly on web.
///  * Put real content *behind* the bar (use `extendBody: true` or a Stack),
///    otherwise there is nothing to refract and it looks flat.
class LiquidGlassNavBar extends StatelessWidget {
  const LiquidGlassNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.height = 72,
    this.borderRadius = 32,
    this.margin = const EdgeInsets.fromLTRB(18, 0, 18, 12),
    this.activeColor,
    this.inactiveColor,
    this.settings,
  }) : assert(items.length >= 2);

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<LiquidNavItem> items;
  final double height;
  final double borderRadius;
  final EdgeInsets margin;
  final Color? activeColor;
  final Color? inactiveColor;
  final LiquidGlassSettings? settings;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final active = activeColor ?? Color(0xFFF4F5FB);
    final inactive = inactiveColor ?? scheme.onSurface.withValues(alpha: 0.6);

    return SafeArea(
      top: false,
      child: Padding(
        padding: margin,
        child: LiquidGlassLayer(
          settings:
              settings ??
              const LiquidGlassSettings(
                thickness: 20,
                blur: 10,
                glassColor: Color(0x22FFFFFF),
                lightIntensity: 1.5,
              ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: borderRadius),
            glassContainsChild: false,
            child: SizedBox(
              height: height,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final itemWidth = constraints.maxWidth / items.length;

                  return Stack(
                    children: [
                      // Sliding selection highlight
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOutCubic,
                        left: currentIndex * itemWidth,
                        top: 0,
                        bottom: 0,
                        width: itemWidth,
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(
                                borderRadius - 6,
                              ),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.35),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Tab items
                      Row(
                        children: List.generate(items.length, (i) {
                          final selected = i == currentIndex;
                          final item = items[i];
                          final color = selected ? active : inactive;

                          return Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => onTap(i),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AnimatedScale(
                                    scale: selected ? 1.12 : 1.0,
                                    duration: const Duration(milliseconds: 250),
                                    curve: Curves.easeOut,
                                    child: Icon(
                                      selected ? item.activeIcon : item.icon,
                                      color: color,
                                      size: 26,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 250),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: color,
                                      fontWeight: selected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                    ),
                                    child: Text(item.label),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Example usage
// ---------------------------------------------------------------------------
//
// class HomeShell extends StatefulWidget {
//   const HomeShell({super.key});
//   @override
//   State<HomeShell> createState() => _HomeShellState();
// }
//
// class _HomeShellState extends State<HomeShell> {
//   int _index = 0;
//
//   final _pages = const [
//     Center(child: Text('Home')),
//     Center(child: Text('Expense')),
//     Center(child: Text('Transaction')),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBody: true,
//       body: Stack(
//         children: [
//           // Colorful backdrop so the glass has something to refract.
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     Color(0xFF7F7FD5),
//                     Color(0xFF86A8E7),
//                     Color(0xFF91EAE4),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           _pages[_index],
//         ],
//       ),
//       bottomNavigationBar: LiquidGlassNavBar(
//         currentIndex: _index,
//         onTap: (i) => setState(() => _index = i),
//         items: const [
//           LiquidNavItem(
//             icon: Icons.home_outlined,
//             activeIcon: Icons.home_rounded,
//             label: 'Home',
//           ),
//           LiquidNavItem(icon: Icons.add_rounded, label: 'Expense'),
//           LiquidNavItem(
//             icon: Icons.receipt_long_outlined,
//             activeIcon: Icons.receipt_long_rounded,
//             label: 'Transaction',
//           ),
//         ],
//       ),
//     );
//   }
// }
