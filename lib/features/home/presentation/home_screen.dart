import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/responsive_grid.dart';
import '../../../shared/components/brand.dart';
import '../../../shared/components/theme_toggle.dart';

/// Mode accueil : aucune donnée financière ni administrative.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Brand(),
        actions: const [ThemeToggle(), SizedBox(width: 8)],
      ),
      body: AppPage(
        centered: true,
        maxWidth: 820,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: AppLogo(size: 96)),
            const SizedBox(height: 16),
            Text(
              'Bienvenue',
              textAlign: TextAlign.center,
              style: text.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Choisissez une action',
              textAlign: TextAlign.center,
              style: text.bodyLarge,
            ),
            const SizedBox(height: 32),
            ResponsiveGrid(
              minItemWidth: 300,
              children: [
                _Action(
                  icon: FontAwesomeIcons.qrcode,
                  title: 'Scanner une carte',
                  subtitle: "Valider l'accès d'un adhérent",
                  color: AppColors.green,
                  foreground: AppColors.ink,
                  onTap: () => context.go('/scanner'),
                ),
                _Action(
                  icon: FontAwesomeIcons.ticket,
                  title: 'Accès journalier',
                  subtitle: 'Encaisser une séance',
                  color: AppColors.ink,
                  foreground: AppColors.white,
                  onTap: () => context.go('/journalier'),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Center(
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.onSurface,
                  minimumSize: const Size(64, 48),
                ),
                icon: const FaIcon(FontAwesomeIcons.userShield, size: 16),
                label: const Text('Administration'),
                onPressed: () => context.go('/connexion'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.foreground,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color foreground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      color: color,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: Column(
        children: [
          FaIcon(icon, size: 48, color: foreground),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: text.titleLarge?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: foreground),
          ),
        ],
      ),
    );
  }
}
