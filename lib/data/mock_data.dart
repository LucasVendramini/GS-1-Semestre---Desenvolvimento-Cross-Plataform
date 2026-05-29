import '../models/alert_model.dart';

final List<AlertModel> mockAlerts = [
  AlertModel(
    id: "1",
    regionName: "Baixada Santista, SP",
    currentRateMm: 4.2,
    riskLevel: "Alto",
    projection2050: "Submersão parcial de áreas de orla e manguezais.",
    description: "Anomalias detectadas pelo satélite Jason-3 indicam aceleração térmica intensa na região.",
  ),
  AlertModel(
    id: "2",
    regionName: "Recife, PE",
    currentRateMm: 5.1,
    riskLevel: "Crítico",
    projection2050: "Avanço do mar sobre vias arteriais e infraestrutura urbana crítica.",
    description: "Combinação de subsidência do solo e elevação oceânica, exigindo obras de contenção imediatas.",
  ),
  AlertModel(
    id: "3",
    regionName: "Rio de Janeiro, RJ",
    currentRateMm: 3.8,
    riskLevel: "Médio",
    projection2050: "Aumento da frequência de ressacas extremas nas zonas sul e oeste.",
    description: "Dados de marégrafos apontam tendências contínuas de elevação nas últimas duas décadas.",
  ),
];