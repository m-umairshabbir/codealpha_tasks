import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../Config/colors/colors.dart';
import 'my_groups_screen.dart';
import 'discover_groups_screen.dart';

class CollaborationPage extends StatelessWidget {
  const CollaborationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Collaboration', style: TextStyle(color: Colors.white)),
          backgroundColor:AppColors.teal,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            tabs: [
              Tab(icon: FaIcon(FontAwesomeIcons.users), text: 'My Groups'),
              Tab(icon: FaIcon(FontAwesomeIcons.search), text: 'Discover'),
            ],
          ),
        ),
        body: TabBarView(
          children: const [
            MyGroupsScreen(),
            DiscoverGroupsScreen(),
          ],
        ),
      ),
    );
  }
}
