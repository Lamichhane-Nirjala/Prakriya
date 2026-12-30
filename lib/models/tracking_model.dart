import 'package:material_ui/material_ui.dart';

class TrackingModel {
  final String title;
  final String id;
  final String status;
  final String stage;
  final double progress;
  final String progressLabel;
  final String nextStep;
  final String uploadedDocuments;
  final String actionLabel;
  final IconData icon;
  final Color color;
  final bool needsAction;
  final bool isComplete;

  const TrackingModel({
    required this.title,
    required this.id,
    required this.status,
    required this.stage,
    required this.progress,
    required this.progressLabel,
    required this.nextStep,
    required this.uploadedDocuments,
    required this.actionLabel,
    required this.icon,
    required this.color,
    this.needsAction = false,
    this.isComplete = false,
  });
}

class TrackingStatusSummary {
  final String label;
  final Color color;
  final Color background;
  final IconData icon;

  const TrackingStatusSummary({
    required this.label,
    required this.color,
    required this.background,
    required this.icon,
  });
}
