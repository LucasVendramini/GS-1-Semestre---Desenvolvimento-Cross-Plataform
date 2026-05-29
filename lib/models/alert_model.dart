class AlertModel {
  final String id;
  final String regionName;
  final double currentRateMm;
  final String riskLevel; // "Alto", "Médio", "Crítico"
  final String projection2050;
  final String description;

  AlertModel({
    required this.id,
    required this.regionName,
    required this.currentRateMm,
    required this.riskLevel,
    required this.projection2050,
    required this.description,
  });
}