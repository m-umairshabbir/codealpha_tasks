import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:snipscholar/core/Config/config_barrel.dart';

import '../../../../../Config/colors/colors.dart';
import '../components/bell_notification_icon.dart';
import '../desktop/components/side_menu.dart';
import '../desktop/components/snippet_grid.dart';
import '../desktop/components/tagline_section.dart';

class MobileView extends StatelessWidget {
  const MobileView({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('profile');
    final String? imagePath = box.get('imagePath');

    final ImageProvider profileImage = imagePath != null && File(imagePath).existsSync()
        ? FileImage(File(imagePath))
        : const AssetImage("images/default.png");

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: 80, // Increased height
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          // child: SizedBox(
          //   height: 48,
          //   // child: TextField(
          //   //   onTapOutside: (event) {
          //   //     FocusManager.instance.primaryFocus?.unfocus();
          //   //   },
          //   //   decoration: InputDecoration(
          //   //     contentPadding: const EdgeInsets.symmetric(horizontal: 15),
          //   //     hintText: "Search",
          //   //     suffixIcon: IconButton(
          //   //         onPressed: () {},
          //   //         icon: const Icon(Icons.search_rounded)
          //   //     ),
          //   //     border: OutlineInputBorder(
          //   //       borderSide: const BorderSide(color: AppColors.teal),
          //   //       borderRadius: BorderRadius.circular(12),
          //   //     ),
          //   //     focusedBorder: OutlineInputBorder(
          //   //       borderRadius: BorderRadius.circular(12),
          //   //       borderSide: const BorderSide(color: AppColors.primaryColor),
          //   //     ),
          //   //     filled: true,
          //   //     fillColor: Colors.white10,
          //   //   ),
          //   // ),
          // ),
        ),
        actions: [

          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, RouteNames.userProfile);
              },
              child: CircleAvatar(
                radius: 20,
                backgroundImage: profileImage,
              ),
            ),
          ),
        ],
      ),

      drawer: SidebarMenu(),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            TaglineSection(),
            SnippetGrid(),
          ],
        ),
      ),
    );
  }
}
