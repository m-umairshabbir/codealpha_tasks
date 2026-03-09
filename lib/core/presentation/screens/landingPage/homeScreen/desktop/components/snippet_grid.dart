import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:snipscholar/core/presentation/screens/landingPage/homeScreen/desktop/components/snippet_card.dart';

class SnippetGrid extends StatelessWidget {
  const SnippetGrid({super.key});

  Future<List<Map<String, dynamic>>> _fetchSnippets() async {
    // Fetch all public snippets from Firestore
    final snapshot = await FirebaseFirestore.instance
        .collection('snippets')
        .where('access', isEqualTo: 'public') // Only fetch public snippets
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return {
        'category': data['category'] ?? '',
        'content': data['content'] ?? '',
        'snippetId': doc.id,
        'access': data['access'] ?? 'public', // Add this if not already present
        'pageUrl': data['pageUrl'] ?? '', // ADD THIS
      };


    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _fetchSnippets(), // Fetch public snippets from Firestore
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: SpinKitCircle(color: Colors.blueGrey));
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return const Center(child: Text('Failed to load snippets.'));
        }

        final snippets = snapshot.data!;
        if (snippets.isEmpty) {
          return const Center(child: Text('No public snippets available.'));
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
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
              access: snippet['access'],
              url: snippet['pageUrl'],
            );

          },
        );
      },
    );
  }
}
