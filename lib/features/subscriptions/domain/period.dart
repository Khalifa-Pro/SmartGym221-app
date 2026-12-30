import 'dart:math' as math;

/// Calcule la période d'un abonnement (bornes incluses). Un renouvellement
/// anticipé commence au lendemain de la période en cours.
({DateTime start, DateTime end}) nextPeriod({
  required DateTime today,
  DateTime? currentEnd,
  required int value,
  required String unit,
}) {
  final base = DateTime(today.year, today.month, today.day);
  final start = currentEnd != null && !currentEnd.isBefore(base)
      ? DateTime(currentEnd.year, currentEnd.month, currentEnd.day + 1)
      : base;
  if (unit == 'day') {
    return (
      start: start,
      end: DateTime(start.year, start.month, start.day + value - 1),
    );
  }
  // Mois calendaires : le 31 janvier + 1 mois se termine fin février.
  final lastDay = DateTime(start.year, start.month + value + 1, 0).day;
  final anniversary = DateTime(
      start.year, start.month + value, math.min(start.day, lastDay));
  final end = start.day > lastDay
      ? anniversary
      : DateTime(anniversary.year, anniversary.month, anniversary.day - 1);
  return (start: start, end: end);
}
