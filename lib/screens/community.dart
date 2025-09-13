import 'dart:ui';
import 'package:flutter/material.dart';

// Represents a single insight or community post.
class CommunityPost {
  final String userName;
  final String insight;
  final String avatarUrl;
  final String timeAgo;
  final int likesCount;
  final int commentsCount;

  CommunityPost({
    required this.userName,
    required this.insight,
    required this.avatarUrl,
    required this.timeAgo,
    required this.likesCount,
    required this.commentsCount,
  });
}

// GlassCard widget for glassy effect (reuse from dashboard.dart)
class GlassCard extends StatelessWidget {
  final Widget child;
  const GlassCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withOpacity(
          0.65,
        ), // White glass effect, more visible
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

// The new community screen widget.
class CommunityScreen extends StatelessWidget {
  CommunityScreen({super.key});

  // A list of mock community posts to populate the feed.
  final List<CommunityPost> posts = [
    CommunityPost(
      userName: 'Mr. Sharma',
      insight:
          'Saved 5% of energy yesterday by turning off lights in empty rooms!',
      avatarUrl: 'https://i.pravatar.cc/150?img=68',
      timeAgo: '2h ago',
      likesCount: 25,
      commentsCount: 3,
    ),
    CommunityPost(
      userName: 'Aisha Khan',
      insight: 'Used my smart thermostat and saved 10% on heating this week!',
      avatarUrl: 'https://i.pravatar.cc/150?img=43',
      timeAgo: '4h ago',
      likesCount: 12,
      commentsCount: 1,
    ),
    CommunityPost(
      userName: 'John Doe',
      insight:
          'Switched to LED bulbs and reduced my energy use by 8%. Small changes make a big difference!',
      avatarUrl: 'https://i.pravatar.cc/150?img=50',
      timeAgo: '1d ago',
      likesCount: 50,
      commentsCount: 5,
    ),
    CommunityPost(
      userName: 'Maria Lopez',
      insight:
          'Unplugged all my electronics when not in use. Saved 3% of energy!',
      avatarUrl: 'https://i.pravatar.cc/150?img=59',
      timeAgo: '2d ago',
      likesCount: 8,
      commentsCount: 0,
    ),
    CommunityPost(
      userName: 'David Chen',
      insight:
          'Set my washing machine to a cold cycle and saved energy. Feeling good about my eco-friendly choice!',
      avatarUrl: 'https://i.pravatar.cc/150?img=60',
      timeAgo: '3d ago',
      likesCount: 34,
      commentsCount: 7,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 16.0, bottom: 8.0),
                child: Text(
                  'Community',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return GlassCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundImage: NetworkImage(post.avatarUrl),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.grey[400],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.baseline,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Text(
                                            post.userName,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            post.timeAgo,
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        post.insight,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[800],
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.favorite_border,
                                        size: 18, color: Colors.red),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${post.likesCount}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.mode_comment_outlined,
                                        size: 18, color: Colors.blueGrey),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${post.commentsCount}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.blueGrey,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}