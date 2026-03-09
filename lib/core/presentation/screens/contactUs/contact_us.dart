import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:snipscholar/core/Config/colors/colors.dart';
import 'package:snipscholar/core/presentation/screens/landingPage/homeScreen/desktop/components/side_menu.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> teamMembers = [
    {
      "name": "Muhammad Umair Shabbir",
      "email": "theumair3191@gmail.com",
      "github": "https://github.com/member1",
      "linkedin": "https://linkedin.com/in/member1",
      "image": "images/umair.png",
    },
    {
      "name": "Muhammad Awais Israr",
      "email": "awais@gmail.com",
      "github": "https://github.com/member2",
      "linkedin": "https://linkedin.com/in/member2",
      "image": "images/awais.png",
    },
    {
      "name": "Huzaifa Ahmad",
      "email": "huzaifa@gmail.com",
      "github": "https://github.com/member3",
      "linkedin": "https://linkedin.com/in/member3",
      "image": "images/sc2.jpg",
    },
  ];

  final List<Map<String, dynamic>> socialLinks = [
    {"icon": FontAwesomeIcons.envelope, "url": "mailto:snipscholar@gmail.com"},
    {"icon": FontAwesomeIcons.github, "url": "https://github.com/snipscholar"},
    {"icon": FontAwesomeIcons.linkedin, "url": "https://linkedin.com"},
    {"icon": FontAwesomeIcons.facebook, "url": "https://facebook.com"},
    {"icon": FontAwesomeIcons.instagram, "url": "https://instagram.com"},
  ];

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width >= 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      drawer: SidebarMenu(),
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text("Contact Us", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.teal,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Get in Touch With Our Team",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87))
                .animate().fade(duration: 600.ms).slideY(begin: -0.3),
            const SizedBox(height: 20),

            // Email & Social Icons
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 20,
              children: socialLinks.map((link) {
                return IconButton(
                  icon: FaIcon(link["icon"], size: 30, color: Colors.black87),
                  onPressed: () => _launchURL(link["url"]),
                  tooltip: link["url"],
                ).animate().fade(duration: 500.ms).scale();
              }).toList(),
            ),

            const SizedBox(height: 40),

            // Team Member Cards
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: teamMembers.map((member) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: isDesktop ? 250 : double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 6)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage(member["image"]),
                      ),
                      const SizedBox(height: 10),
                      Text(member["name"],
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text(member["email"], style: const TextStyle(color: Colors.grey)),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.github),
                            onPressed: () => _launchURL(member["github"]),
                          ),
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.linkedin),
                            onPressed: () => _launchURL(member["linkedin"]),
                          ),
                        ],
                      )
                    ],
                  ),
                ).animate().fade(duration: 800.ms).slideY();
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
