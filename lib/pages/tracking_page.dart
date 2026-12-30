import 'package:material_ui/material_ui.dart';

import '../models/service_item.dart';
import '../theme/app_colors.dart';
import '../widgets/page_header.dart';
import '../widgets/service_card.dart';
import 'service_details_page.dart';

class TrackingPage extends StatefulWidget {
  final List<ServiceItem> services;
  final Set<String> savedServices;
  final Function(String) onSave;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  const TrackingPage({
    super.key,
    required this.services,
    required this.savedServices,
    required this.onSave,
    this.onNotificationsTap,
    this.onProfileTap,
  });

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  bool showSavedServices = false;

  static const applications = [
    _TrackedApplication(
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
    _TrackedApplication(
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
    _TrackedApplication(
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

  @override
  Widget build(BuildContext context) {
    final savedItems = widget.services
        .where((service) => widget.savedServices.contains(service.title))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: PageHeader(
                title: 'Tracking',
                subtitle: 'Applications and saved services',
                onNotificationsTap: widget.onNotificationsTap,
                onProfileTap: widget.onProfileTap,
              ),
            ),
            SliverToBoxAdapter(
              child: _TrackingTabs(
                showSavedServices: showSavedServices,
                applicationCount: applications.length,
                savedCount: savedItems.length,
                onSelect: (showSaved) {
                  setState(() => showSavedServices = showSaved);
                },
              ),
            ),
            if (showSavedServices) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 9),
                  child: Text(
                    savedItems.isEmpty
                        ? 'No saved services yet'
                        : '${savedItems.length} saved services',
                    style: const TextStyle(
                      color: AppColors.darkBlue,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              if (savedItems.isEmpty)
                const SliverToBoxAdapter(child: _EmptySavedState())
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final service = savedItems[index];
                      return ServiceCard(
                        service: service,
                        isSaved: true,
                        onSave: () => widget.onSave(service.title),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ServiceDetailsPage(service: service),
                          ),
                        ),
                      );
                    }, childCount: savedItems.length),
                  ),
                ),
            ] else ...[
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(14, 12, 14, 12),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 7,
                    children: [
                      _StatusPill(
                        label: '3 Verified',
                        color: Color(0xFF254988),
                        background: Color(0xFFDCEBFF),
                        icon: Icons.verified_rounded,
                      ),
                      _StatusPill(
                        label: '2 Pending Action',
                        color: Color(0xFFB7222C),
                        background: Color(0xFFFFE2E2),
                        icon: Icons.error_rounded,
                      ),
                      _StatusPill(
                        label: '1 Under Review',
                        color: Color(0xFF24506B),
                        background: Color(0xFFD9F0FF),
                        icon: Icons.more_horiz_rounded,
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => _ApplicationCard(
                      application: applications[index],
                      onAction: () => _showMessage(
                        applications[index].isComplete
                            ? 'Summary download will be available soon.'
                            : 'Document upload will be available soon.',
                      ),
                      onOpen: () =>
                          _showMessage('${applications[index].title} details'),
                    ),
                    childCount: applications.length,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 1, 14, 20),
                  child: OutlinedButton.icon(
                    onPressed: () => _showMessage(
                      'Complete docket download will be available soon.',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.darkBlue,
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: AppColors.border),
                      minimumSize: const Size.fromHeight(42),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    icon: const Icon(
                      Icons.description_outlined,
                      color: AppColors.primary,
                      size: 16,
                    ),
                    label: const Text(
                      'Download Complete Docket Summary (PDF)',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

class _TrackingTabs extends StatelessWidget {
  final bool showSavedServices;
  final int applicationCount;
  final int savedCount;
  final ValueChanged<bool> onSelect;

  const _TrackingTabs({
    required this.showSavedServices,
    required this.applicationCount,
    required this.savedCount,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFDCE8FC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _TrackingTab(
            label: 'Active Applications',
            count: applicationCount,
            selected: !showSavedServices,
            onTap: () => onSelect(false),
          ),
          _TrackingTab(
            label: 'Saved Services',
            count: savedCount,
            selected: showSavedServices,
            onTap: () => onSelect(true),
          ),
        ],
      ),
    );
  }
}

class _TrackingTab extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _TrackingTab({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: selected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(9),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 3),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected ? AppColors.darkBlue : AppColors.muted,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Container(
                  height: 17,
                  constraints: const BoxConstraints(minWidth: 17),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.darkBlue : AppColors.paleBlue,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      color: selected ? Colors.white : AppColors.darkBlue,
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String label;
  final Color color;
  final Color background;
  final IconData icon;

  const _StatusPill({
    required this.label,
    required this.color,
    required this.background,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 8,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  final _TrackedApplication application;
  final VoidCallback onAction;
  final VoidCallback onOpen;

  const _ApplicationCard({
    required this.application,
    required this.onAction,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final app = application;
    final statusColor = app.needsAction
        ? const Color(0xFFB7222C)
        : app.isComplete
        ? const Color(0xFF254988)
        : AppColors.primary;
    final statusBackground = app.needsAction
        ? const Color(0xFFFFE2E2)
        : app.isComplete
        ? const Color(0xFFDCEBFF)
        : const Color(0xFFE2E8FF);

    return Card(
      margin: const EdgeInsets.only(bottom: 11),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  height: 38,
                  width: 38,
                  decoration: BoxDecoration(
                    color: AppColors.paleBlue,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(app.icon, color: app.color, size: 20),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        app.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.darkBlue,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        app.id,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 8,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusBackground,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    app.status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    app.stage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.ink,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  app.progressLabel,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: app.progress,
                minHeight: 5,
                backgroundColor: const Color(0xFFDCE8FC),
                valueColor: AlwaysStoppedAnimation<Color>(app.color),
              ),
            ),
            const SizedBox(height: 9),
            Row(
              children: [
                Icon(
                  app.needsAction
                      ? Icons.priority_high_rounded
                      : app.isComplete
                      ? Icons.verified_outlined
                      : Icons.schedule_rounded,
                  size: 12,
                  color: app.needsAction ? statusColor : AppColors.muted,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    app.nextStep,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: app.needsAction ? statusColor : AppColors.muted,
                      fontSize: 8,
                      fontWeight: app.needsAction
                          ? FontWeight.w700
                          : FontWeight.normal,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  app.uploadedDocuments,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 32,
                    child: ElevatedButton.icon(
                      onPressed: onAction,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: app.isComplete
                            ? AppColors.paleBlue
                            : const Color(0xFF071A36),
                        foregroundColor: app.isComplete
                            ? AppColors.darkBlue
                            : Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      icon: Icon(
                        app.isComplete
                            ? Icons.download_rounded
                            : Icons.upload_file_rounded,
                        size: 13,
                      ),
                      label: Text(
                        app.actionLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                SizedBox(
                  height: 32,
                  width: 29,
                  child: IconButton(
                    onPressed: onOpen,
                    padding: EdgeInsets.zero,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.paleBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    icon: const Icon(
                      Icons.chevron_right_rounded,
                      size: 17,
                      color: AppColors.darkBlue,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptySavedState extends StatelessWidget {
  const _EmptySavedState();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 18),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.bookmark_border_rounded,
            size: 34,
            color: AppColors.primary,
          ),
          SizedBox(height: 9),
          Text(
            'No saved services yet',
            style: TextStyle(
              color: AppColors.darkBlue,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Bookmark a service to keep it handy here.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.muted, fontSize: 9),
          ),
        ],
      ),
    );
  }
}

class _TrackedApplication {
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

  const _TrackedApplication({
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
