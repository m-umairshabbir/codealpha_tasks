import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../Config/colors/colors.dart';
import '../landingPage/homeScreen/desktop/components/side_menu.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({Key? key}) : super(key: key);

  // Joint email and social links
  static const String jointEmail = 'snipscholar@gmail.com';
  final List<Map<String, String>> socialLinks = const [
    { 'icon': 'email', 'url': 'mailto:snipscholar@gmail.com' },
    { 'icon': 'github', 'url': 'https://github.com/snipscholar' },
    { 'icon': 'linkedin', 'url': 'https://linkedin.com/company/snipscholar' },
    { 'icon': 'facebook', 'url': 'https://facebook.com/snipscholar' },
    { 'icon': 'instagram', 'url': 'https://instagram.com/snipscholar' },
  ];

  // Founders' info
  final List<Map<String, String>> teamMembers = const [
    {
      'name': 'Muhammad Umair Shabbir',
      'role': 'Flutter Developer',
      'avatar': 'images/umair.png',
      'github': 'https://github.com/member1',
      'linkedin': 'https://linkedin.com/in/member1',
    },
    {
      'name': 'Muhammad Awais Israr',
      'role': 'Ai Specialist',
      'avatar': 'images/awais.png',
      'github': 'https://github.com/member2',
      'linkedin': 'https://linkedin.com/in/member2',
    },
    {
      'name': 'Huzaifa Ahmad',
      'role': 'Web Developer',
      'avatar':'images/umair.png',
      'github': 'https://github.com/member3',
      'linkedin': 'https://linkedin.com/in/member3',
    },
  ];

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // ignore: avoid_print
      print('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: SidebarMenu(),

      body: CustomScrollView(
        slivers: [
          // Transparent AppBar with menu & notification
          SliverAppBar(
            pinned: true,
            backgroundColor: Colors.white,
            elevation: 0,
            leading: Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.black87),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            // actions: const [ BellNotificationIcon(notificationCount: 3) ],
            expandedHeight: 0,
          ),

          // Hero Section
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF00A8CC),AppColors.teal],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About SnipScholar',
                    style: Theme.of(context)
                        .textTheme
                        .headlineLarge
                        ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                  ).animate().fadeIn(duration: 600.ms),
                  const SizedBox(height: 8),
                  Text('Learn more about SnipScholar and our mission.',
                    style: const TextStyle(color: Colors.white70, fontSize: 18),
                  ).animate().fadeIn(delay: 200.ms),
                ],
              ),
            ),
          ),

          // Mission Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Our Mission',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.teal,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate().slideX(begin: -0.5).fadeIn(delay: 300.ms),
                        const SizedBox(height: 12),
                        Text(
                          'To empower researchers and students by simplifying research workflows through seamless snippet capture, organization, and AI-driven insights.',
                          style: const TextStyle(fontSize: 16, height: 1.5),
                        ).animate().slideX(begin: -0.5).fadeIn(delay: 500.ms),
                      ],
                    ),
                  ),
                  if (MediaQuery.of(context).size.width >= 800)
                    const SizedBox(width: 24),
                  if (MediaQuery.of(context).size.width >= 800)
                    Expanded(
                      child: Image.asset('assets/png/mission.png', fit: BoxFit.cover)
                          .animate().scale(begin:const Offset(0.8, 0.8)).fadeIn(delay: 700.ms),
                    ),
                ],
              ),
            ),
          ),

          // Features Grid
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                const features = [
                  'Capture Snippets',
                  'Organize Effortlessly',
                  'AI Summaries',
                  'Group Collaboration',
                  'Cross-Platform Sync',
                ];
                const icons = [
                  Icons.content_copy,
                  Icons.folder,
                  Icons.smart_toy,
                  Icons.group,
                  Icons.sync,
                ];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icons[index], size: 40, color: AppColors.teal)
                            .animate().fadeIn(delay: (index * 200).ms),
                        const SizedBox(height: 12),
                        Text(features[index], textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                        ).animate().slideY(begin: 0.2, delay: (index * 200 + 200).ms),
                      ],
                    ),
                  ),
                );
              }, childCount: 5),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width < 600 ? 2 : 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1,
              ),
            ),
          ),

          // Team Carousel
          SliverToBoxAdapter(
            child: SizedBox(
              height: 260,
              child: PageView.builder(
                controller: PageController(viewportFraction: 0.8),
                itemCount: teamMembers.length,
                itemBuilder: (context, index) {
                  final member = teamMembers[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 6,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundImage: AssetImage(member['avatar']!),
                            ).animate().scale(begin:const Offset(0.8, 0.8),  duration: 600.ms),
                            const SizedBox(height: 12),
                            Text(member['name']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            Text(member['role']!, style: const TextStyle(color: Colors.grey)),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.code),
                                  onPressed: () => _launchURL(member['github']!),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.business),
                                  onPressed: () => _launchURL(member['linkedin']!),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: (index * 300).ms);
                },
              ),
            ),
          ),

          // Contact Section
          SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Get In Touch',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.teal),
                    ).animate().fadeIn(duration: 600.ms),
                    const SizedBox(height: 12),
                    Text(jointEmail, style: const TextStyle(fontSize: 16)).animate().fadeIn(delay: 200.ms),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 16,
                      children: socialLinks.map((link) {
                        IconData icon;
                        switch (link['icon']) {
                          case 'github': icon = Icons.code; break;
                          case 'linkedin': icon = Icons.business; break;
                          case 'facebook': icon = Icons.facebook; break;
                          case 'instagram': icon = Icons.camera_alt; break;
                          default: icon = Icons.email;
                        }
                        return IconButton(
                          icon: Icon(icon, size: 28, color: AppColors.teal),
                          onPressed: () => _launchURL(link['url']!),
                        ).animate().scale(begin: const Offset(0.5, 0.5),  end:const Offset(1.0, 1.0), duration: 500.ms).then().fadeIn();
                      }).toList(),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
