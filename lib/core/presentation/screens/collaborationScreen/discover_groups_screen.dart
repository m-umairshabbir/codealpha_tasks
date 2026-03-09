// lib/screens/collaboration/discover_groups_screen.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'discover_group_card.dart';

class DiscoverGroupsScreen extends StatelessWidget {
  const DiscoverGroupsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('groups').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final allDocs = snapshot.data?.docs ?? [];
        final filtered = allDocs.where((doc) {
          final members = List.from((doc.data() as Map<String, dynamic>)['members'] ?? []);
          return !members.contains(uid);
        }).toList();

        if (filtered.isEmpty) {
          return const Center(child: Text("No new groups to discover."));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            final doc = filtered[index];
            final data = doc.data() as Map<String, dynamic>;
            return DiscoverGroupCard(
              groupName: data['name'] as String,
              description: data['description'] as String,
              groupId: doc.id,
            );
          },
        );
      },
    );
  }
}
