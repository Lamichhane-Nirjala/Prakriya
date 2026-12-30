import 'package:material_ui/material_ui.dart';

import '../data/tracking_data.dart';
import '../models/service_item.dart';
import '../theme/app_colors.dart';
import '../widgets/page_header.dart';
import '../widgets/service_card.dart';
import 'service_details_page.dart';

class ServicesPage extends StatefulWidget {
  final List<ServiceItem> services;
  final TextEditingController searchController;
  final Set<String> savedServices;
  final Function(String) onSave;
  final String displayName;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  const ServicesPage({
    super.key,
    required this.services,
    required this.searchController,
    required this.savedServices,
    required this.onSave,
    required this.displayName,
    this.onNotificationsTap,
    this.onProfileTap,
  });

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  String selectedCategory = 'All';

  List<String> get categories => [
    'All',
    ...widget.services.map((service) => service.category).toSet(),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredServices = widget.services.where((service) {
      final matchesCategory =
          selectedCategory == 'All' || service.category == selectedCategory;
      final query = widget.searchController.text.trim().toLowerCase();
      final matchesSearch =
          query.isEmpty ||
          service.title.toLowerCase().contains(query) ||
          service.subtitle.toLowerCase().contains(query) ||
          service.category.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: PageHeader(
                title: 'Good morning, ${widget.displayName}',
                subtitle: 'Your public services, all in one place.',
                onNotificationsTap: widget.onNotificationsTap,
                onProfileTap: widget.onProfileTap,
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.darkBlue, AppColors.primary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -14,
                        bottom: -27,
                        child: Icon(
                          Icons.account_balance_rounded,
                          size: 125,
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'CITIZEN SERVICE PORTAL',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 17),
                          const SizedBox(
                            width: 235,
                            child: Text(
                              'Everything you need, right here.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 23,
                                height: 1.2,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const SizedBox(
                            width: 240,
                            child: Text(
                              'Find services, prepare documents and follow your applications.',
                              style: TextStyle(
                                color: Color(0xDDEAF0FF),
                                fontSize: 11,
                                height: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          OutlinedButton.icon(
                            onPressed: () {
                              FocusScope.of(context).requestFocus(FocusNode());
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.darkBlue,
                              backgroundColor: Colors.white,
                              side: BorderSide.none,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 11,
                              ),
                            ),
                            icon: const Icon(Icons.search_rounded, size: 17),
                            label: const Text(
                              'Explore services',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 2),
                child: Row(
                  children: [
                    Expanded(
                      child: _SummaryTile(
                        icon: Icons.grid_view_rounded,
                        value: widget.services.length.toString().padLeft(
                          2,
                          '0',
                        ),
                        label: 'Services',
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _SummaryTile(
                        icon: Icons.pending_actions_rounded,
                        value: trackingApplications
                            .where((application) => !application.isComplete)
                            .length
                            .toString()
                            .padLeft(2, '0'),
                        label: 'In progress',
                        color: Color(0xFFE59B36),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _SummaryTile(
                        icon: Icons.check_circle_outline_rounded,
                        value: trackingApplications
                            .where((application) => application.isComplete)
                            .length
                            .toString()
                            .padLeft(2, '0'),
                        label: 'Completed',
                        color: Color(0xFF2C9B72),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
                child: Text(
                  'Find a service',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.darkBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: widget.searchController,
                  decoration: InputDecoration(
                    hintText: 'Search services or categories',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: widget.searchController.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            onPressed: () {
                              widget.searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 53,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  itemCount: categories.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = selectedCategory == category;
                    return ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: AppColors.darkBlue,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.darkBlue
                            : AppColors.border,
                      ),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : AppColors.ink,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) =>
                          setState(() => selectedCategory = category),
                    );
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        selectedCategory == 'All'
                            ? 'Popular services'
                            : selectedCategory,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: AppColors.darkBlue,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    Text(
                      '${filteredServices.length} available',
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (filteredServices.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: Text('No services match your search.')),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final service = filteredServices[index];
                    return ServiceCard(
                      service: service,
                      isSaved: widget.savedServices.contains(service.title),
                      onSave: () => widget.onSave(service.title),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ServiceDetailsPage(service: service),
                        ),
                      ),
                    );
                  }, childCount: filteredServices.length),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _SummaryTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 17, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.darkBlue,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 9, color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}
