// lib/screens/collaboration/my_groups_screen.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'create_group_dialogue.dart';
import 'group_card.dart';

class MyGroupsScreen extends StatelessWidget {
  const MyGroupsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('groups')
            .where('members', arrayContains: uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(child: Text("You haven't joined any groups."));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;
              return GroupCard(
                groupName: data['name'] as String,
                members: (data['members'] as List).length,
                groupId: doc.id,
                onOpenGroup: () {
                  // TODO: Navigate to a GroupDetailsScreen
                  // Navigator.pushNamed(context, '/group/${doc.id}');
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const CreateGroupDialog(),
        ),
        label: const Text('Create Group'),
        icon: const Icon(Icons.group_add),
        backgroundColor: Colors.teal,
      ),
    );
  }
}
