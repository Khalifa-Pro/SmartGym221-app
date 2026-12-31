import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router/destinations.dart';
import '../../app/theme/app_colors.dart';
import '../../core/widgets/breakpoints.dart';
import '../../features/authentication/presentation/session.dart';
import 'brand.dart';
import 'theme_toggle.dart';

/// Menu latéral permanent sur grand écran, tiroir sur téléphone et tablette
/// en portrait.
class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= Breakpoints.sidebar;
    final current = adminDestinations.firstWhere(
      (d) => d.path != '/admin' && location.startsWith(d.path),
      orElse: () => adminDestinations.first,
    );

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: wide
            ? null
            : Builder(
                builder: (context) => IconButton(
                  tooltip: 'Menu',
                  icon: const FaIcon(FontAwesomeIcons.bars, size: 18),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
        title: Text(current.label),
        actions: const [ThemeToggle(), SizedBox(width: 8)],
      ),
      drawer: wide
          ? null
          : Drawer(
              backgroundColor: AppColors.ink,
              child: _Menu(location: location, inDrawer: true),
            ),
      body: wide
          ? Row(
              children: [
                SizedBox(
                  width: 260,
                  child: Material(
                    color: AppColors.ink,
                    child: _Menu(location: location, inDrawer: false),
                  ),
                ),
                Expanded(child: child),
              ],
            )
          : child,
    );
  }
}

class _Menu extends ConsumerWidget {
  const _Menu({required this.location, required this.inDrawer});

  final String location;
  final bool inDrawer;

  void _open(BuildContext context, String path) {
    final router = GoRouter.of(context);
    if (inDrawer) Scaffold.of(context).closeDrawer();
    router.go(path);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Une ListView : le menu défile sur un téléphone en mode paysage.
    return SafeArea(
      right: false,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(8, 8, 8, 20),
            child: Brand(color: AppColors.white),
          ),
          for (final destination in adminDestinations)
            _MenuItem(
              label: destination.label,
              icon: destination.icon,
              selected: destination.path == '/admin'
                  ? location == '/admin'
                  : location.startsWith(destination.path),
              onTap: () => _open(context, destination.path),
            ),
          const Divider(color: AppColors.darkBorder, height: 24),
          _MenuItem(
            label: "Retour à l'accueil",
            icon: FontAwesomeIcons.arrowRightFromBracket,
            selected: false,
            onTap: () {
              // Quitter l'administration ferme la session.
              final session = ref.read(sessionProvider.notifier);
              _open(context, '/');
              session.state = null;
            },
          ),
          const Padding(
            padding: EdgeInsets.all(14),
            child: Text('Version 1.0.0 (5)',
                style: TextStyle(color: Colors.white54, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.ink : AppColors.white;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: selected ? AppColors.green : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  SizedBox(
                    width: 24,
                    child: Center(
                      child: FaIcon(icon, size: 17, color: color),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: color,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
