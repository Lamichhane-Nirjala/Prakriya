import 'package:material_ui/material_ui.dart';

import '../models/service_item.dart';
import '../theme/app_colors.dart';
import '../widgets/page_header.dart';
import 'service_details_page.dart';

class VisaPage extends StatelessWidget {
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  const VisaPage({super.key, this.onNotificationsTap, this.onProfileTap});

  static const visaCategories = [
    ServiceItem(
      title: 'Tourist Visa',
      subtitle: 'For travel, holidays, and visiting Nepal.',
      category: 'Visa · Tourism',
      icon: Icons.flight_takeoff_rounded,
      duration: 'Depends on visa type',
      durationLabel: 'Typical stay',
      eligibility: 'For foreign nationals visiting Nepal for tourism. Entry rules vary by nationality and can change, so confirm eligibility before traveling.',
      requiredDocuments: [
        'Valid passport meeting current validity requirements',
        'Completed visa application or arrival documentation',
        'Travel and accommodation details, if requested',
        'Return or onward travel details, if required',
      ],
      applicationSteps: [
        'Check current entry rules for your nationality.',
        'Choose the appropriate tourist visa type and duration.',
        'Complete the official visa application and prepare your documents.',
        'Submit the application through the designated channel and follow its instructions.',
      ],
      feeInformation: 'Visa fees depend on nationality, duration, and application method. Confirm the current fee with the Department of Immigration.',
      officialAgency: 'Department of Immigration',
    ),
    ServiceItem(
      title: 'Business Visa',
      subtitle: 'For eligible business visits and investment activities.',
      category: 'Visa · Business',
      icon: Icons.business_center_outlined,
      duration: 'As approved',
      durationLabel: 'Visa duration',
      eligibility: 'For foreign nationals traveling for business purposes. The permitted activities and approval requirements depend on the visit and current immigration rules.',
      requiredDocuments: [
        'Valid passport and completed visa application',
        'Invitation or recommendation from the relevant business or organization',
        'Supporting details about the planned business activities',
        'Additional documents requested by the responsible authority',
      ],
      applicationSteps: [
        'Confirm that the planned activities fit the business visa category.',
        'Obtain any required invitation or recommendation documents.',
        'Complete the application using the official immigration channel.',
        'Submit supporting documents and follow the authority’s instructions.',
      ],
      feeInformation: 'Fees and permitted stay depend on the approved visa. Verify current rates with the Department of Immigration.',
      officialAgency: 'Department of Immigration',
    ),
    ServiceItem(
      title: 'Student Visa',
      subtitle: 'For international students studying in Nepal.',
      category: 'Visa · Study',
      icon: Icons.school_outlined,
      duration: 'As approved',
      durationLabel: 'Visa duration',
      eligibility: 'For students accepted to an eligible educational program in Nepal. Approval and renewal conditions are set by the relevant authorities.',
      requiredDocuments: [
        'Valid passport and completed visa application',
        'Admission or enrollment letter from the educational institution',
        'Recommendation or approval documents, if required',
        'Proof of funds and other supporting records requested by the authority',
      ],
      applicationSteps: [
        'Secure admission to an eligible educational program.',
        'Ask the institution which recommendation documents are required.',
        'Complete the official student visa application.',
        'Submit the application and follow the decision and renewal instructions.',
      ],
      feeInformation: 'Student visa fees and renewal conditions can vary. Confirm current details with the Department of Immigration and your institution.',
      officialAgency: 'Department of Immigration',
    ),
    ServiceItem(
      title: 'Work Visa',
      subtitle: 'For foreign nationals seeking authorized employment.',
      category: 'Visa · Work',
      icon: Icons.work_outline_rounded,
      duration: 'As approved',
      durationLabel: 'Visa duration',
      eligibility: 'For foreign nationals who have obtained the required employment and government approvals. A visa alone does not replace work authorization.',
      requiredDocuments: [
        'Valid passport and completed visa application',
        'Employment agreement or appointment details',
        'Work permit and recommendations required for the role',
        'Additional identity and supporting documents requested by the authority',
      ],
      applicationSteps: [
        'Confirm the employer has obtained the required work authorization.',
        'Collect the employment, permit, and recommendation documents.',
        'Complete the official work visa application.',
        'Submit the application and follow approval and renewal conditions.',
      ],
      feeInformation: 'Fees depend on the approved visa and current rules. Confirm the latest schedule with the Department of Immigration.',
      officialAgency: 'Department of Immigration',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: PageHeader(
                title: 'Visa services',
                subtitle: 'Clear guidance for every journey.',
                onNotificationsTap: onNotificationsTap,
                onProfileTap: onProfileTap,
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.darkBlue,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Planning a visit?',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'Review visa categories and typical stay durations.',
                            style: TextStyle(
                              color: Color(0xCCDDE7FF),
                              fontSize: 11,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.flight_takeoff_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Visa categories',
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      '${visaCategories.length} options',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final visa = visaCategories[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ServiceDetailsPage(service: visa),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                color: AppColors.paleBlue,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Icon(
                                visa.icon,
                                color: AppColors.primary,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    visa.title,
                                    style: const TextStyle(
                                      color: AppColors.ink,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    visa.subtitle,
                                    style: const TextStyle(
                                      color: AppColors.muted,
                                      fontSize: 11,
                                      height: 1.35,
                                    ),
                                  ),
                                  const SizedBox(height: 9),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.paleBlue,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      '${visa.durationLabel}  •  ${visa.duration}',
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.chevron_right_rounded,
                              size: 18,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }, childCount: visaCategories.length),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
