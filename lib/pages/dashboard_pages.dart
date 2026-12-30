import 'package:material_ui/material_ui.dart';

import '../data/service_data.dart';
import '../data/user_data.dart';
import '../models/service_item.dart';
import '../models/user_model.dart';
import '../theme/app_colors.dart';
import 'profile_page.dart';
import 'saved_page.dart';
import 'services_page.dart';
import 'tracking_page.dart';
import 'visa_page.dart';

class DashboardPage extends StatefulWidget {
  final UserModel user;

  const DashboardPage({super.key, this.user = demoUser});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final TextEditingController searchController = TextEditingController();

  final Set<String> savedServices = {};

  final List<ServiceItem> services = serviceItems;

  void toggleSavedService(String title) {
    setState(() {
      if (savedServices.contains(title)) {
        savedServices.remove(title);
      } else {
        savedServices.add(title);
      }
    });
  }

  void openProfile() {
    setState(() => selectedIndex = 4);
  }

  void showNotifications() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('You are all caught up.')));
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ServicesPage(
        services: services,
        searchController: searchController,
        savedServices: savedServices,
        onSave: toggleSavedService,
        displayName: widget.user.displayName,
        onNotificationsTap: showNotifications,
        onProfileTap: openProfile,
      ),
      VisaPage(
        onNotificationsTap: showNotifications,
        onProfileTap: openProfile,
      ),
      TrackingPage(
        services: services,
        savedServices: savedServices,
        onSave: toggleSavedService,
        onNotificationsTap: showNotifications,
        onProfileTap: openProfile,
      ),
      SavedPage(
        services: services,
        savedServices: savedServices,
        onSave: toggleSavedService,
        onNotificationsTap: showNotifications,
        onProfileTap: openProfile,
      ),
      ProfilePage(
        user: widget.user,
        onNotificationsTap: showNotifications,
        onProfileTap: openProfile,
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        backgroundColor: Colors.white,
        indicatorColor: AppColors.paleBlue,
        elevation: 0,
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.flight_outlined),
            selectedIcon: Icon(Icons.flight_rounded),
            label: 'Visa',
          ),
          NavigationDestination(
            icon: Icon(Icons.track_changes_outlined),
            selectedIcon: Icon(Icons.track_changes_rounded),
            label: 'Tracking',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
