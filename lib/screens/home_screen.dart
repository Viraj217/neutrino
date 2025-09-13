import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'dashboard.dart';
import 'community.dart';
import 'leaderboard.dart';
import 'insights.dart';
// The entry point of the application.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    // Center(child: Text('Dashboard Screen', style: TextStyle(fontSize: 20))),
    DashboardScreen(),
    // Center(child: Text('Community Screen', style: TextStyle(fontSize: 20))),
    CommunityScreen(),
    // const Center(child: Text('Leaderboard Screen', style: TextStyle(fontSize: 20))),
    LeaderboardScreen(),
    // const Center(child: Text('Insights Screen', style: TextStyle(fontSize: 20))),
    InsightsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
          child: GNav(
            rippleColor: Colors.grey[800]!, 
            hoverColor: Colors.grey[700]!, 
            haptic: true, 
            tabBorderRadius: 15,
            tabActiveBorder: Border.all(color: Colors.transparent), 
            curve: Curves.easeOutExpo, 
            duration: const Duration(milliseconds: 250), 
            gap: 8, 
            color: Colors.grey[800],
            activeColor: Colors.white,
            iconSize: 24,
            tabBackgroundColor: const Color(0xFF755DC1), 
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5), 
            tabs: const [
              GButton(
                icon: Icons.dashboard,
                text: 'Dashboard',
              ),
              GButton(
                icon: Icons.people,
                text: 'Community',
              ),
              GButton(
                icon: Icons.leaderboard,
                text: 'Leaderboard',
              ),
              GButton(
                icon: Icons.insights,
                text: 'Insights',
              )
            ],
            selectedIndex: _selectedIndex,
            onTabChange: _onItemTapped,
          ),
        ),
      ),
    );
  }
}
