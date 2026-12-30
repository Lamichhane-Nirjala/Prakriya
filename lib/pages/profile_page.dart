import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/page_header.dart';
import '../widgets/profile_option.dart';

class ProfilePage extends StatelessWidget {
  final String displayName;
  final String email;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  const ProfilePage({
    super.key,
    this.displayName = 'Nirjala',
    this.email = '',
    this.onNotificationsTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageHeader(
                title: 'My profile',
                subtitle: 'Your account and preferences.',
                onNotificationsTap: onNotificationsTap,
                onProfileTap: onProfileTap,
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(20, 8, 20, 22),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.darkBlue, AppColors.primary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 31,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            email.isEmpty ? 'Preview account' : email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xDDEAF0FF),
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(height: 9),
                          const Text(
                            'DEMO ACCOUNT',
                            style: TextStyle(
                              color: Color(0xDDEAF0FF),
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.verified_user_outlined,
                      color: Colors.white70,
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Text(
                  'Account settings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkBlue,
                  ),
                ),
              ),
              ProfileOption(
                icon: Icons.person_outline_rounded,
                title: 'Personal information',
                subtitle: 'View and edit your details',
                onTap: () {},
              ),
              ProfileOption(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: 'Manage your notifications',
                onTap: () {},
              ),
              ProfileOption(
                icon: Icons.lock_outline_rounded,
                title: 'Privacy & security',
                subtitle: 'Manage your account security',
                onTap: () {},
              ),
              ProfileOption(
                icon: Icons.help_outline_rounded,
                title: 'Help & support',
                subtitle: 'Get assistance',
                onTap: () {},
              ),
              ProfileOption(
                icon: Icons.logout_rounded,
                title: 'Logout',
                subtitle: 'Sign out of your account',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Logout selected')),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
