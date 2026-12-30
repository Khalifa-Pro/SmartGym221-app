import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AdminDestination {
  const AdminDestination(this.label, this.path, this.icon);

  final String label;
  final String path;
  final IconData icon;
}

const adminDestinations = <AdminDestination>[
  AdminDestination('Tableau de bord', '/admin', FontAwesomeIcons.gaugeHigh),
  AdminDestination('Adhérents', '/admin/adherents', FontAwesomeIcons.users),
  AdminDestination(
      'Abonnements', '/admin/abonnements', FontAwesomeIcons.idCard),
  AdminDestination(
      'Échéances', '/admin/echeances', FontAwesomeIcons.hourglassHalf),
  AdminDestination(
      'Paiements', '/admin/paiements', FontAwesomeIcons.moneyBillWave),
  AdminDestination('Caisse', '/admin/caisse', FontAwesomeIcons.cashRegister),
  AdminDestination('Dépenses', '/admin/depenses', FontAwesomeIcons.receipt),
  AdminDestination('Rapports', '/admin/rapports', FontAwesomeIcons.chartColumn),
  AdminDestination('Paramètres', '/admin/parametres', FontAwesomeIcons.gear),
  AdminDestination('Sécurité', '/admin/securite', FontAwesomeIcons.userShield),
  AdminDestination(
      'Sauvegardes', '/admin/sauvegardes', FontAwesomeIcons.database),
  AdminDestination('Licence', '/admin/licence', FontAwesomeIcons.key),
];
