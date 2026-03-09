import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:snipscholar/core/Config/colors/colors.dart';
import 'package:snipscholar/core/presentation/screens/landingPage/homeScreen/desktop/components/side_menu.dart';

class FAQScreen extends StatelessWidget {
  final List<Map<String, String>> faqs = [
    {
      "question": "What is SnipScholar?",
      "answer":
      "SnipScholar is a research assistant platform that helps users save, summarize, explain, and organize web snippets for personal or collaborative use."
    },
    {
      "question": "How do I save a snippet?",
      "answer":
      "You can save snippets using our Chrome Extension by copying text from any webpage. Snippets are automatically categorized and can be accessed in the app."
    },
    {
      "question": "Can I share my snippets?",
      "answer":
      "Yes, you can make snippets Public, Private, or share them with specific groups. Group-based access is managed from the Collaboration tab."
    },
    {
      "question": "How does summarization and explanation work?",
      "answer":
      "We use AI models to automatically summarize and explain the text snippets you collect, making your research easier and faster."
    },
    {
      "question": "Is my data secure?",
      "answer":
      "Yes, your data is stored securely in Firebase and only visible to you unless you explicitly share it."
    },
  ];

  FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      drawer: SidebarMenu(),
      appBar: AppBar(
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("FAQs", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.teal,
      ),
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Frequently Asked Questions",
              style: TextStyle(
                fontSize: isDesktop ? 32 : 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ).animate().fade().slideY(begin: -0.2),

            const SizedBox(height: 30),

            ...faqs.map((faq) {
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    )
                  ],
                ),
                child: Theme(
                  data: Theme.of(context).copyWith(
                    dividerColor: Colors.transparent,
                    splashColor: Colors.transparent,
                  ),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    childrenPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    collapsedIconColor: AppColors.teal,
                    iconColor: AppColors.teal,
                    title: Text(
                      faq["question"]!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    children: [
                      Text(
                        faq["answer"]!,
                        style: const TextStyle(fontSize: 16, color: Colors.black87),
                      )
                    ],
                  ),
                ),
              ).animate().fade(duration: 400.ms).slideX(begin: -0.1);
            }).toList(),
          ],
        ),
      ),
    );
  }
}
