import 'package:flutter/material.dart';
import 'package:study_session_planner/utils/app_assets.dart';
import 'package:study_session_planner/utils/app_colors.dart';
import 'package:study_session_planner/model/model.dart';
import 'package:study_session_planner/screens/add_session_sheet.dart';
import 'package:study_session_planner/screens/empty_state.dart';
import 'package:study_session_planner/screens/profile.dart';

/// Screen 2 - Home (also shows the empty state when there are no sessions).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Session> _sessions = [];

  int get _total => _sessions.length;
  int get _done => _sessions.where((s) => s.done).length;
  int get _pending => _total - _done;

  Future<void> _openNewSessionSheet() async {
    final session = await showModalBottomSheet<Session>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => const NewSessionSheet(),
    );

    if (session != null) {
      setState(() {
        _sessions.add(session);
        _sessions.sort((a, b) => a.dateTime.compareTo(b.dateTime));
      });
    }
  }

  void _toggleDone(Session session) {
    setState(() {
      session.done = !session.done; //if true then make it false if done then make padding on tap
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBg,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.orange,
        elevation: 3,
        shape: const CircleBorder(),
        onPressed: _openNewSessionSheet,
        child: const Icon(
          AppAssets.add,
          color: AppColors.fabIcon,
          size: 28,
        ),
      ),

      //bottom navigation bar 
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 8),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: AppColors.purple,
          unselectedItemColor: Colors.black87,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          currentIndex: 0,
          onTap: (index) {
            if (index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(AppAssets.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppAssets.profile),
              label: 'Profile',
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Header and statistics
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 56, 16, 60),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.headerGradientStart,
                      AppColors.headerGradientEnd,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'StudyNest',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Hello, Nimra!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'You have $_total session${_total == 1 ? '' : 's'} planned',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: -26,
                child: Row(
                  children: [
                    StatBox(label: 'Total', value: _total),
                    const SizedBox(width: 10),
                    StatBox(label: 'Pending', value: _pending),
                    const SizedBox(width: 10),
                    StatBox(label: 'Done', value: _done),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 26),

          // Empty state or session list
          Expanded(
            child: _sessions.isEmpty
                ? const EmptyContent()
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 90),
                    children: [
                      const Text(
                        'Upcoming sessions',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 12),
                      for (final session in _sessions)
                        SessionCard(
                          session: session,
                          onToggle: () => _toggleDone(session),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// Statistics Box
// ============================================================
class StatBox extends StatelessWidget {
  final String label;
  final int value;

  const StatBox({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.mutedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// Session Card
// ============================================================
class SessionCard extends StatelessWidget {
  final Session session;
  final VoidCallback onToggle;

  const SessionCard({
    super.key,
    required this.session,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final done = session.done;   //This stores the session's current Boolean completion status in a local variable.If session.done is true, done is true. If the session is not completed, done is false.

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),
                if (session.description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    session.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.mutedText,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      AppAssets.calendar,
                      size: 12,
                      color: AppColors.mutedText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      formatDate(session.date),
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.mutedText,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      AppAssets.time,
                      size: 12,
                      color: AppColors.mutedText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      session.time.format(context),
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.mutedText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onToggle,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: done
                    ? AppColors.doneBg
                    : AppColors.pendingBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                done ? 'Done' : 'Pending',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: done
                      ? AppColors.doneText
                      : AppColors.pendingText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}