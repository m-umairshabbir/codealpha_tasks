// lib/screens/collaboration/group_card.dart

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GroupCard extends StatelessWidget {
  final String groupName;
  final int members;
  final String groupId;
  final VoidCallback onOpenGroup;

  const GroupCard({
    super.key,
    required this.groupName,
    required this.members,
    required this.groupId,
    required this.onOpenGroup,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const FaIcon(FontAwesomeIcons.users, color: Colors.teal),
        title: Text(groupName),
        subtitle: Text('$members members'),
        trailing: TextButton(
          onPressed: onOpenGroup,
          child: const Text('Open'),
        ),
      ),
    );
  }
}
