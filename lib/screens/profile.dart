import 'package:flutter/material.dart';
import 'package:study_session_planner/screens/auth/login.dart';
import 'package:study_session_planner/utils/app_assets.dart';
import 'package:study_session_planner/utils/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Show logout confirmation, then go back to the login screen
  void logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text(
            'Are you sure you want to logout?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // Close the dialog
                Navigator.pop(dialogContext);

                // Go to Login and clear all previous screens
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBg,

      // Purple header
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 155,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.headerGradientStart,
                  AppColors.headerGradientEnd,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20),

                // Profile picture
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.orange,
                  child: Text(
                    'NS',
                    style: TextStyle(
                      color: AppColors.darkText,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 6),

                Text(
                  'Nimra Siddiqui',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  'nimrasidd19@gmail.com',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),

          // Main profile content
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: Column(
                  children: [
                    // Statistics cards
                    Transform.translate(
                      offset: const Offset(0, -16),
                      child: Row(
                        children: const [
                          Expanded(
                            child: StatCard(
                              number: '4',
                              label: 'Total',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: StatCard(
                              number: '3',
                              label: 'Pending',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: StatCard(
                              number: '1',
                              label: 'Done',
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Next session information
                    const InfoCard(
                      title: 'Next session',
                      value: 'Data Structures revision',
                    ),

                    const SizedBox(height: 10),

                    // Completion rate
                    const InfoCard(
                      title: 'Completion rate',
                      value: '75%',
                    ),

                    const SizedBox(height: 10),

                    // Membership information
                    const InfoCard(
                      title: 'Member since',
                      value: 'Sep 2026',
                    ),

                    const SizedBox(height: 14),

                    // Logout button
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: OutlinedButton.icon(
                        onPressed: () => logout(context),
                        icon: const Icon(
                          AppAssets.logout,
                          size: 14,
                        ),
                        label: const Text(
                          'Logout',
                          style: TextStyle(
                            fontSize: 11,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.purple,
                          side: const BorderSide(
                            color: AppColors.purple,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // Bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: 1,
        selectedItemColor: AppColors.purple,
        unselectedItemColor: AppColors.mutedText,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          if (index == 0) {
            // Return to the previous Home screen
            Navigator.pop(context);
          }
          // Index 1 is already the Profile screen
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              AppAssets.home,
              size: 19,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              AppAssets.profile,
              size: 19,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Statistics card
class StatCard extends StatelessWidget {
  final String number;
  final String label;

  const StatCard({
    super.key,
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              color: AppColors.purple,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            label,
            style: const TextStyle(
              color: AppColors.mutedText,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
}

// Information card
class InfoCard extends StatelessWidget {
  final String title;
  final String value;

  const InfoCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.mutedText,
                fontSize: 9,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: AppColors.darkText,
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}