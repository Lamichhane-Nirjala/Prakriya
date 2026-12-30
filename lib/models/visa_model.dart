import 'service_item.dart';

class VisaModel extends ServiceItem {
  const VisaModel({
    required super.title,
    required super.subtitle,
    required super.category,
    required super.icon,
    required super.duration,
    super.durationLabel,
    required super.eligibility,
    required super.requiredDocuments,
    required super.applicationSteps,
    required super.feeInformation,
    required super.officialAgency,
  });
}
