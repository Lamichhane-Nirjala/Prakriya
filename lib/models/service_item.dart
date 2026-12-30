import 'package:material_ui/material_ui.dart';

class ServiceItem {
  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final String duration;
  final String durationLabel;
  final String eligibility;
  final List<String> requiredDocuments;
  final List<String> applicationSteps;
  final String feeInformation;
  final String officialAgency;

  const ServiceItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.duration,
    this.durationLabel = 'Processing time',
    required this.eligibility,
    required this.requiredDocuments,
    required this.applicationSteps,
    required this.feeInformation,
    required this.officialAgency,
  });
}
