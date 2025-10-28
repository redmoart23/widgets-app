import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subtitle,
    required this.link,
    required this.icon,
  });
}

const appMenuItems = <MenuItem>[
  MenuItem(
    title: 'Buttons',
    subtitle: 'Buttons Screen',
    link: '/buttons',
    icon: Icons.smart_button,
  ),
  MenuItem(
    title: 'Cards',
    subtitle: 'Style Cards Screen',
    link: '/cards',
    icon: Icons.credit_card,
  ),
  MenuItem(
    title: 'Progress Indicators',
    subtitle: 'General and controlled',
    link: '/progress',
    icon: Icons.bar_chart_outlined,
  ),
  MenuItem(
    title: 'Snackbars and dialogs',
    subtitle: 'Snackbars and dialogs Screen',
    link: '/snackbars',
    icon: Icons.info_outline_rounded,
  ),
  MenuItem(
    title: 'Animated Screen',
    subtitle: 'Animated Screen',
    link: '/animated',
    icon: Icons.play_arrow_rounded,
  ),
  MenuItem(
    title: 'UI Controls',
    subtitle: 'UI Controls Screen',
    link: '/ui-controls',
    icon: Icons.settings_outlined,
  ),
  MenuItem(
    title: 'App Tutorial',
    subtitle: 'App Tutorial Screen',
    link: '/tutorial',
    icon: Icons.school_outlined,
  ),
  MenuItem(
    title: 'Infinite Scroll',
    subtitle: 'Infinite Scroll Screen',
    link: '/infinite-scroll',
    icon: Icons.arrow_downward_rounded,
  ),
  MenuItem(
    title: 'Counter',
    subtitle: 'Counter Screen',
    link: '/counter',
    icon: Icons.add_rounded,
  ),
  MenuItem(
    title: 'Theme Changer',
    subtitle: 'Theme Changer Screen',
    link: '/theme-changer',
    icon: Icons.color_lens_outlined,
  ),
];
