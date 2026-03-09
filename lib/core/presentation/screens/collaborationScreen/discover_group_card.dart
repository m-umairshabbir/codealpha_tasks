// lib/screens/collaboration/discover_group_card.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DiscoverGroupCard extends StatelessWidget {
  final String groupName;
  final String description;
  final String groupId;

  const DiscoverGroupCard({
    Key? key,
    required this.groupName,
    required this.description,
    required this.groupId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Card(
      child: ListTile(
        leading: const FaIcon(FontAwesomeIcons.globe, color: Colors.blue),
        title: Text(groupName),
        subtitle: Text(description),
        trailing: ElevatedButton.icon(
          icon: const Icon(Icons.add),
          label: const Text('Join'),
          onPressed: () async {
            if (uid == null) return;
            await FirebaseFirestore.instance
                .collection('groups')
                .doc(groupId)
                .update({
              'members': FieldValue.arrayUnion([uid]),
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('You have joined the group!')),
            );
          },
        ),
      ),
    );
  }
}
