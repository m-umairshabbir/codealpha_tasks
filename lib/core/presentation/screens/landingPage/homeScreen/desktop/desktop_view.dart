import 'package:flutter/material.dart';

import 'components/navbar.dart';
import 'components/side_menu.dart';
import 'components/snippet_grid.dart';
import 'components/tagline_section.dart';


class DesktopView extends StatelessWidget {
  const DesktopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const TopNavBar(),
          Expanded(
            child: Row(
              children: [
                Expanded(flex: 2, child: SidebarMenu()),
                const Expanded(
                  flex: 8,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        TaglineSection(),
                        SnippetGrid(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}