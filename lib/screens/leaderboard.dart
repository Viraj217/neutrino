import 'dart:ui';
import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for the leaderboard with profile images
    final List<Map<String, dynamic>> leaderboardData = [
      {'rank': 1, 'name': 'Sharma', 'savings': 1500, 'profileImage': 'https://placehold.co/100x100/A3E4D7/333333?text=S'},
      {'rank': 2, 'name': 'Raj', 'savings': 1250, 'profileImage': 'https://placehold.co/100x100/D2B4DE/333333?text=R'},
      {'rank': 3, 'name': 'Alisha', 'savings': 1100, 'profileImage': 'https://placehold.co/100x100/FADBD8/333333?text=A'},
      {'rank': 4, 'name': 'Ram', 'savings': 950, 'profileImage': 'https://placehold.co/100x100/B2EBF2/333333?text=R'},
      {'rank': 5, 'name': 'Malay', 'savings': 880, 'profileImage': 'https://placehold.co/100x100/E5E8E8/333333?text=M'},
      {'rank': 6, 'name': 'Keshav', 'savings': 720, 'profileImage': 'https://placehold.co/100x100/F9E79F/333333?text=K'},
      {'rank': 7, 'name': 'Viraj', 'savings': 610, 'profileImage': 'https://placehold.co/100x100/D5F5E3/333333?text=V'},
      {'rank': 8, 'name': 'Alyaa', 'savings': 540, 'profileImage': 'https://placehold.co/100x100/F4DCD6/333333?text=A'},
      {'rank': 9, 'name': 'Yash', 'savings': 480, 'profileImage': 'https://placehold.co/100x100/D7BDE2/333333?text=Y'},
      {'rank': 10, 'name': 'Mahi', 'savings': 330, 'profileImage': 'https://placehold.co/100x100/AED6F1/333333?text=M'},
    ];

    // Mock current user data for demonstration
    final Map<String, dynamic> currentUser = {
      'rank': 15,
      'name': 'You',
      'savings': 200,
      'profileImage': 'https://placehold.co/100x100/FFD180/333333?text=U',
    };

    final int totalUsers = leaderboardData.length + 1; // Include the current user
    final double myPercentile = totalUsers > 1
        ? (1 - (currentUser['rank'] - 1) / (totalUsers - 1)) * 100
        : 100;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE9E3F7), // Very light purple
              Color(0xFFD6CFF0), // Even lighter purple
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // --- Scrollable Content ---
              Padding(
                padding: const EdgeInsets.only(top: 80.0), // Space for the fixed header
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        // Percentile display for the current user
                        Center(
                          child: Text(
                            'You are in the top ${myPercentile.toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // --- Full List View ---
                        GlassCard(
                          child: Column(
                            children: [
                              // Column Headers
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 12.0, horizontal: 16.0),
                                child: Row(
                                  children: [
                                    const SizedBox(
                                      width: 40,
                                      child: Text(
                                        'Rank',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.deepPurple,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    const CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Colors.transparent,
                                    ),
                                    const SizedBox(width: 16),
                                    const Expanded(
                                      child: Text(
                                        'Name',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.deepPurple,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ),
                                    const Text(
                                      'Carbon Saved',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.deepPurple,
                                        fontFamily: 'Poppins',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: leaderboardData.length,
                                itemBuilder: (context, index) {
                                  final user = leaderboardData[index];
                                  bool isCurrentUser = user['name'] == currentUser['name'];

                                  return LeaderboardListItem(
                                    rank: user['rank'],
                                    name: user['name'],
                                    savings: user['savings'],
                                    imageUrl: user['profileImage'],
                                    isCurrentUser: isCurrentUser,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        if (currentUser['rank'] > leaderboardData.length)
                          Column(
                            children: [
                              const SizedBox(height: 24),
                              GlassCard(
                                child: LeaderboardListItem(
                                  rank: currentUser['rank'],
                                  name: currentUser['name'],
                                  savings: currentUser['savings'],
                                  imageUrl: currentUser['profileImage'],
                                  isCurrentUser: true,
                                ),
                              ),
                            ],
                          ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
              // --- Fixed Header at the top ---
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  width: double.infinity,
                  color: const Color(0xFFE9E3F7).withOpacity(0.85),
                  padding: const EdgeInsets.only(top: 16.0, bottom: 8.0, left: 32.0),
                  child: const Text(
                    'Leaderboard',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable Glass Card Widget
class GlassCard extends StatelessWidget {
  final Widget child;
  const GlassCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withOpacity(0.65),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.10),
            blurRadius: 24,
            spreadRadius: 2,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.35), width: 1.8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: child,
        ),
      ),
    );
  }
}

// Widget for the list items
class LeaderboardListItem extends StatelessWidget {
  final int rank;
  final String name;
  final int savings;
  final String imageUrl;
  final bool isCurrentUser;

  const LeaderboardListItem({
    super.key,
    required this.rank,
    required this.name,
    required this.savings,
    required this.imageUrl,
    this.isCurrentUser = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isCurrentUser ? const Color(0xFFD6CFF0).withOpacity(0.8) : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              '#$rank',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
                color: Color(0xFF2E2C4D),
              ),
            ),
          ),
          const SizedBox(width: 16),
          CircleAvatar(
            backgroundColor: const Color(0xFF755DC1),
            radius: 20,
            backgroundImage: NetworkImage(imageUrl),
            onBackgroundImageError: (exception, stackTrace) {
              // Fallback to a person icon if the image fails to load
              print('Image failed to load: $exception');
            },
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Row(
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: rank == 1 ? FontWeight.bold : FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: const Color(0xFF2E2C4D),
                  ),
                ),
                if (rank == 1)
                  const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Icon(
                      Icons.emoji_events,
                      color: Colors.amber,
                      size: 20,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            '${savings}kg CO₂',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFamily: 'Poppins',
              color: Color(0xFF755DC1),
            ),
          ),
        ],
      ),
    );
  }
}
