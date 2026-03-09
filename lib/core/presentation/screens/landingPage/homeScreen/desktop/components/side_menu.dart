import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:snipscholar/core/Config/route/route_names.dart';

import '../../../../../../Config/colors/colors.dart';
import '../../../../../../bloc/sideBarMenu/side_bar_bloc.dart';

class SidebarMenu extends StatelessWidget {
  SidebarMenu({super.key});

  final List<Map<String, dynamic>> menuItems = [
    {"icon": Icons.dashboard, "title": "Dashboard", "route": RouteNames.landingScreen},
    {"icon": Icons.book, "title": "My Snippets", "route": RouteNames.mySnippetScreen},
    {"icon": Icons.explore, "title": "FAQ's", "route": RouteNames.faqScreen},
    {"icon": Icons.contact_mail, "title": "About Us", "route": RouteNames.aboutUsScreen},
    {"icon": Icons.phone, "title": "Contact Us", "route": RouteNames.contactUsScreen},
  ];

  void _navigateTo(BuildContext context, int index) {
    Navigator.pop(context); // Close drawer

    final String routeName = menuItems[index]["route"];
    Navigator.pushNamed(context, routeName);

    context.read<SidebarBloc>().add(SidebarItemSelected(index));
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width >= 800;

    return Drawer(
      backgroundColor: AppColors.whitish,
      child: BlocBuilder<SidebarBloc, SidebarState>(
        builder: (context, state) {
          return Column(
            children: [
              const SizedBox(height: 15),

              if (!isDesktop)
                Image.asset(
                  "images/logo.png",
                  height: 100,
                  width: 180,
                  fit: BoxFit.contain,
                  color: AppColors.primaryColor,
                ),

              const SizedBox(height: 10),

              // Menu Items
              ...List.generate(menuItems.length, (index) {
                bool isSelected = state.selectedIndex == index;
                return GestureDetector(
                  onTap: () => _navigateTo(context, index),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.teal : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Icon(
                        menuItems[index]["icon"],
                        color: isSelected ? AppColors.primaryColor : Colors.blueGrey,
                        size: 30,
                      ),
                      title: Text(
                        menuItems[index]["title"],
                        style: TextStyle(
                          fontSize: 20,
                          color: isSelected ? AppColors.whitish : Colors.blueGrey,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              }),

              const Spacer(),

              // Logout Button
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await FirebaseAuth.instance.signOut();
                    Navigator.pushReplacementNamed(context, RouteNames.signInScreen);
                  },
                  icon: const Icon(Icons.logout, color: Colors.white, size: 24),
                  label: const Text(
                    "Logout",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }
}
