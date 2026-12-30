import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../models/service_item.dart';
import '../widgets/page_header.dart';
import '../widgets/service_card.dart';
import 'service_details_page.dart';

class SavedPage extends StatelessWidget {
  final List<ServiceItem> services;
  final Set<String> savedServices;
  final Function(String) onSave;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  const SavedPage({
    super.key,
    required this.services,
    required this.savedServices,
    required this.onSave,
    this.onNotificationsTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final savedItems = services
        .where((service) => savedServices.contains(service.title))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: PageHeader(
                title: 'Saved services',
                subtitle: 'Quick access to services you bookmarked.',
                onNotificationsTap: onNotificationsTap,
                onProfileTap: onProfileTap,
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                child: Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: AppColors.paleBlue,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.bookmark_rounded,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          '${savedItems.length} ${savedItems.length == 1 ? 'service' : 'services'} saved for later',
                          style: const TextStyle(
                            color: AppColors.darkBlue,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (savedItems.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(32, 0, 32, 80),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.bookmark_add_outlined,
                        size: 52,
                        color: AppColors.primary,
                      ),
                      SizedBox(height: 14),
                      Text(
                        'Your shortlist starts here',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.darkBlue,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Tap the bookmark on any service to keep it handy.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final service = savedItems[index];
                    return ServiceCard(
                      service: service,
                      isSaved: true,
                      onSave: () => onSave(service.title),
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
          ],
        ),
      ),
    );
  }
}
