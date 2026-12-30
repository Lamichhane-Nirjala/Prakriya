import 'package:material_ui/material_ui.dart';

import '../models/service_item.dart';
import '../theme/app_colors.dart';
import 'profile_page.dart';
import 'saved_page.dart';
import 'services_page.dart';
import 'tracking_page.dart';
import 'visa_page.dart';

class DashboardPage extends StatefulWidget {
  final String displayName;
  final String email;

  const DashboardPage({
    super.key,
    this.displayName = 'Nirjala',
    this.email = '',
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final TextEditingController searchController = TextEditingController();

  final Set<String> savedServices = {};

  final List<ServiceItem> services = const [
    ServiceItem(
      title: 'National Identity Card (NID)',
      subtitle: 'Apply for or manage your national identity card.',
      category: 'Identification',
      icon: Icons.badge_outlined,
      duration: '5-7 working days',
      eligibility: 'For citizens who meet the current national identity registration requirements. Confirm age and enrollment rules with the department.',
      requiredDocuments: [
        'Citizenship certificate or accepted identity proof',
        'Birth date and family details',
        'Current and permanent address information',
        'Original documents for in-person verification',
      ],
      applicationSteps: [
        'Review the current enrollment instructions.',
        'Complete the registration form with your personal details.',
        'Visit the assigned center for document and biometric verification.',
        'Keep your reference number to check progress.',
      ],
      feeInformation: 'Check with the department for current fees and any applicable charges.',
      officialAgency: 'Department of National ID and Civil Registration',
    ),
    ServiceItem(
      title: 'e-Passport Issue & Renewal',
      subtitle: 'Apply for a new passport or renew your passport.',
      category: 'Consular Affairs',
      icon: Icons.menu_book_outlined,
      duration: '10-15 working days',
      eligibility: 'For Nepali citizens applying for a passport or renewing an existing passport. Requirements can vary by applicant and application location.',
      requiredDocuments: [
        'Citizenship certificate or accepted identity proof',
        'Existing passport when applying for a renewal',
        'Pre-enrollment or appointment confirmation, if required',
        'Payment receipt or supporting records requested by the office',
      ],
      applicationSteps: [
        'Complete the official pre-enrollment form.',
        'Book or confirm an appointment at the appropriate office.',
        'Bring original documents for verification and biometrics.',
        'Use your application reference to follow the passport status.',
      ],
      feeInformation: 'Passport fees depend on service type and location. Confirm the latest fee before applying.',
      officialAgency: 'Department of Passports',
    ),
    ServiceItem(
      title: 'Smart Driving License',
      subtitle: 'Apply for your smart driving license.',
      category: 'Transport',
      icon: Icons.directions_car_outlined,
      duration: '15-20 working days',
      eligibility: 'Applicants must meet the current age, identity, and category requirements and complete required examinations.',
      requiredDocuments: [
        'Citizenship certificate or accepted identity proof',
        'Completed online application or registration details',
        'Medical or eye examination result, if required',
        'Payment confirmation for applicable examination fees',
      ],
      applicationSteps: [
        'Select the correct license category and review its requirements.',
        'Complete the application and choose an available appointment.',
        'Attend document verification and required examinations.',
        'Track the application for test and card-production updates.',
      ],
      feeInformation: 'Examination and license fees vary by category. Confirm current rates with the transport office.',
      officialAgency: 'Department of Transport Management',
    ),
    ServiceItem(
      title: 'Permanent Account Number (PAN)',
      subtitle: 'Register for your personal PAN number.',
      category: 'Tax & Revenue',
      icon: Icons.account_balance_outlined,
      duration: 'Instant verification',
      eligibility: 'For individuals or organizations that need a PAN for tax and revenue activities.',
      requiredDocuments: [
        'Identity document for the applicant or authorized representative',
        'Current contact and address information',
        'Recent photograph, if requested by the registration channel',
        'Organization registration details for a business PAN',
      ],
      applicationSteps: [
        'Choose individual or business PAN registration.',
        'Complete the registration form with accurate identity details.',
        'Submit supporting information through the official revenue channel.',
        'Save the PAN confirmation for future tax-related services.',
      ],
      feeInformation: 'Confirm any applicable charges and current PAN rules with the Inland Revenue Department.',
      officialAgency: 'Inland Revenue Department',
    ),
    ServiceItem(
      title: 'Police Clearance Certificate',
      subtitle: 'Request your police clearance certificate.',
      category: 'Legal & Police',
      icon: Icons.verified_user_outlined,
      duration: '3-5 working days',
      eligibility: 'For applicants who need a police clearance for an official purpose. Additional requirements depend on the requesting organization.',
      requiredDocuments: [
        'Citizenship certificate or passport identity page',
        'Current address and contact information',
        'Recent photograph, if requested during online registration',
        'Application reference and any purpose-specific supporting documents',
      ],
      applicationSteps: [
        'Complete the police clearance request form.',
        'Upload the requested identity and supporting documents.',
        'Respond to any follow-up request from the reviewing office.',
        'Check the application status and obtain the certificate when issued.',
      ],
      feeInformation: 'Check the official police clearance channel for current fees and processing rules.',
      officialAgency: 'Nepal Police',
    ),
    ServiceItem(
      title: 'Consular Citizen Help Desk',
      subtitle: 'Get assistance with government services.',
      category: 'Support',
      icon: Icons.support_agent_outlined,
      duration: 'Available 24/7',
      eligibility: 'Open to anyone who needs help understanding a government or consular service.',
      requiredDocuments: [],
      applicationSteps: [
        'Choose the service you need help with.',
        'Describe your question and include a reference number if you have one.',
        'Follow the guidance provided or contact the responsible agency.',
      ],
      feeInformation: 'Support guidance is informational.',
      officialAgency: 'PRAKRIYA Citizen Support',
    ),
  ];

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
        displayName: widget.displayName,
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
        displayName: widget.displayName,
        email: widget.email,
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
