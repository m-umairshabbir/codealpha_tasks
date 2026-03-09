import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:snipscholar/core/Config/colors/colors.dart';
import 'package:snipscholar/core/presentation/screens/landingPage/homeScreen/desktop/components/side_menu.dart';
import 'package:snipscholar/core/presentation/screens/landingPage/homeScreen/desktop/components/snippet_card.dart';

class UserSnippetsScreen extends StatefulWidget {
  const UserSnippetsScreen({super.key});

  @override
  _UserSnippetsScreenState createState() => _UserSnippetsScreenState();
}

class _UserSnippetsScreenState extends State<UserSnippetsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  Future<List<Map<String, dynamic>>> _fetchSnippets(String accessType) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return [];

    // Fetch snippets created by the current user, filtered by access type (public or private)
    final snapshot = await FirebaseFirestore.instance
        .collection('snippets')
        .where('createdBy', isEqualTo: uid)  // Snippets created by the current user
        .where('access', isEqualTo: accessType)  // Filter by public or private
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return {
        'category': data['category'] ?? '',
        'content': data['content'] ?? '',
        'snippetId': doc.id,
        'access': data['access'] ?? 'public', // <== ADD THIS
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: SidebarMenu(),
      appBar: AppBar(
        centerTitle: true,
        title: const Text("My Snippets",style: TextStyle(color: AppColors.primaryColor),),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.teal,                // Active tab text color
          unselectedLabelColor: Colors.grey,      // Inactive tab text color
          indicatorColor: AppColors.teal,            // Active tab underline color
          indicatorWeight: 3,
          tabs: const [
            Tab(text: "Public Snippets",),
            Tab(text: "Private Snippets"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Public Snippets Tab
          FutureBuilder<List<Map<String, dynamic>>>(
            future: _fetchSnippets('public'),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: SpinKitCircle(color: Colors.blueGrey));
              }
              if (snapshot.hasError || !snapshot.hasData) {
                return const Center(child: Text('Failed to load public snippets.'));
              }

              final snippets = snapshot.data!;
              if (snippets.isEmpty) {
                return const Center(child: Text('No public snippets available.'));
              }

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: MediaQuery.of(context).size.width > 800 ? 3 : 1,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                padding: const EdgeInsets.all(16),
                itemCount: snippets.length,
                itemBuilder: (context, index) {
                  final snippet = snippets[index];
                  return SnippetCard(
                    title: snippet['category'],
                    content: snippet['content'],
                    snippetId: snippet['snippetId'],
                    access: snippet['access'], url: '', // <== ADD THIS
                  );

                },
              );
            },
          ),

          // Private Snippets Tab
          FutureBuilder<List<Map<String, dynamic>>>(
            future: _fetchSnippets('private'),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: SpinKitCircle(color: Colors.blueGrey));
              }
              if (snapshot.hasError || !snapshot.hasData) {
                return const Center(child: Text('Failed to load private snippets.'));
              }

              final snippets = snapshot.data!;
              if (snippets.isEmpty) {
                return const Center(child: Text('No private snippets available.'));
              }

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: MediaQuery.of(context).size.width > 800 ? 3 : 1,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                padding: const EdgeInsets.all(16),
                itemCount: snippets.length,
                itemBuilder: (context, index) {
                  final snippet = snippets[index];
                  return SnippetCard(
                    title: snippet['category'],
                    content: snippet['content'],
                    snippetId: snippet['snippetId'],
                    access: snippet['access'], url: '', // <== ADD THIS
                  );

                },
              );
            },
          ),
        ],
      ),
    );
  }
}
