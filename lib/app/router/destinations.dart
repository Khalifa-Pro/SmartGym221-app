import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AdminDestination {
  const AdminDestination(this.label, this.path, this.icon, [this.phase]);

  final String label;
  final String path;
  final IconData icon;

  /// Phase qui livrera l'écran. `null` : écran déjà présent.
  final int? phase;
}

const adminDestinations = <AdminDestination>[
  AdminDestination('Tableau de bord', '/admin', FontAwesomeIcons.gaugeHigh),
  AdminDestination(
      'Adhérents', '/admin/adherents', FontAwesomeIcons.users),
  AdminDestination(
      'Abonnements', '/admin/abonnements', FontAwesomeIcons.idCard),
  AdminDestination(
      'Paiements', '/admin/paiements', FontAwesomeIcons.moneyBillWave),
  AdminDestination(
      'Dépenses', '/admin/depenses', FontAwesomeIcons.receipt),
  AdminDestination(
      'Rapports', '/admin/rapports', FontAwesomeIcons.chartColumn, 9),
  AdminDestination(
      'Paramètres', '/admin/parametres', FontAwesomeIcons.gear),
  AdminDestination(
      'Sécurité', '/admin/securite', FontAwesomeIcons.userShield),
  AdminDestination(
      'Sauvegardes', '/admin/sauvegardes', FontAwesomeIcons.database, 10),
];
