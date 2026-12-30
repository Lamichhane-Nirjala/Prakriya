import 'package:material_ui/material_ui.dart';

import '../models/tracking_model.dart';
import '../theme/app_colors.dart';

const List<TrackingModel> trackingApplications = [
  TrackingModel(
    title: 'e-Passport Renewal',
    id: '#NPL-2024-8842',
    status: 'In Transit',
    stage: 'Biometrics Verified',
    progress: 0.75,
    progressLabel: '75%',
    nextStep: 'Next: Dispatched to Embassy',
    uploadedDocuments: '4/5 uploaded',
    actionLabel: 'Upload Remaining',
    icon: Icons.menu_book_outlined,
    color: AppColors.primary,
  ),
  TrackingModel(
    title: 'Student Visa Pre-Verification',
    id: '#VIS-ST-991',
    status: 'Action Needed',
    stage: 'Financial Documents Under Review',
    progress: 0.4,
    progressLabel: '40%',
    nextStep: '2 pending documents required',
    uploadedDocuments: '2/4 uploaded',
    actionLabel: 'Upload Remaining Documents',
    icon: Icons.school_outlined,
    color: Color(0xFF7657D5),
    needsAction: true,
  ),
  TrackingModel(
    title: 'PAN Card Online Issuance',
    id: '#PAN-4412',
    status: 'Issued',
    stage: 'Certificate Generated & Dispatched',
    progress: 1,
    progressLabel: '100%',
    nextStep: 'Archived on Central Ledger',
    uploadedDocuments: 'All verified',
    actionLabel: 'Download Summary PDF',
    icon: Icons.credit_card_outlined,
    color: Color(0xFF405DB5),
    isComplete: true,
  ),
];

const List<TrackingStatusSummary> trackingStatusSummaries = [
  TrackingStatusSummary(
    label: '3 Verified',
    color: Color(0xFF254988),
    background: Color(0xFFDCEBFF),
    icon: Icons.verified_rounded,
  ),
  TrackingStatusSummary(
    label: '2 Pending Action',
    color: Color(0xFFB7222C),
    background: Color(0xFFFFE2E2),
    icon: Icons.error_rounded,
  ),
  TrackingStatusSummary(
    label: '1 Under Review',
    color: Color(0xFF24506B),
    background: Color(0xFFD9F0FF),
    icon: Icons.more_horiz_rounded,
  ),
];
