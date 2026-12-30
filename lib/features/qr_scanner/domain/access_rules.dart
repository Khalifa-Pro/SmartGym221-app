enum AccessResult {
  granted('granted', 'Accès autorisé'),
  expired('expired', 'Abonnement expiré'),
  unknownCard('unknown_card', 'Carte inconnue'),
  revokedCard('revoked_card', 'Carte révoquée'),
  inactiveMember('inactive_member', 'Adhérent désactivé'),
  error('error', 'Erreur de validation');

  const AccessResult(this.code, this.label);

  final String code;
  final String label;
}

AccessResult evaluateAccess({
  required bool cardExists,
  required bool cardActive,
  required bool memberActive,
  required bool hasValidSubscription,
}) {
  if (!cardExists) return AccessResult.unknownCard;
  if (!cardActive) return AccessResult.revokedCard;
  if (!memberActive) return AccessResult.inactiveMember;
  if (!hasValidSubscription) return AccessResult.expired;
  return AccessResult.granted;
}
