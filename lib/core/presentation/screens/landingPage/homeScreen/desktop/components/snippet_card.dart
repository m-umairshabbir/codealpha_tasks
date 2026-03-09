import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:snipscholar/core/Config/colors/colors.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:snipscholar/core/Config/config_barrel.dart';
import 'package:snipscholar/core/bloc/explanation/explanation_bloc.dart';
import 'package:snipscholar/core/bloc/explanation/explanation_event.dart';
import 'package:snipscholar/core/presentation/components/components_barrel.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:snipscholar/core/bloc/summary/summary_bloc.dart';
import 'package:snipscholar/core/bloc/summary/summary_event.dart';
import 'package:snipscholar/core/bloc/summary/summary_state.dart';

import '../../../../../../bloc/snippetCard/snippet_card_bloc.dart';

class SnippetCard extends StatelessWidget {
  final String snippetId;
  final String title;
  final String content;
  final String access;
  final String url; // URL for the link

  const SnippetCard({
    super.key,
    required this.snippetId,
    required this.title,
    required this.content,
    required this.access,
    required this.url,
  });

  Future<void> _openUrl(BuildContext context) async {
    if (kDebugMode) {
      print('Trying to launch: $url');
    }

    final fixedUrl = url.startsWith('http') ? url : 'https://$url';
    final uri = Uri.parse(fixedUrl);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      CustomFlushBar.showCustomFlushBar(context: context, message: "url launched", icon: Icon(Icons.check_circle_outline_rounded,color: Colors.white,), backgroundColor: AppColors.lightGreen, duration: Duration(seconds: 5));
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SnippetBloc, SnippetState>(
      builder: (context, state) {
        final isExpanded = state.expandedMap[snippetId] ?? false;

        return GestureDetector(
          onTap: () =>
              context.read<SnippetBloc>().add(ToggleSnippet(snippetId)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
            height: isExpanded ? 280 : 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [
                  isExpanded ? Colors.teal.shade500 : Colors.teal.shade300,
                  Colors.blue.shade400
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26,
                    offset: Offset(0, 4),
                    blurRadius: 10),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FaIcon(
                        access == 'public'
                            ? FontAwesomeIcons.globe
                            : access == 'private'
                                ? FontAwesomeIcons.lock
                                : FontAwesomeIcons.users,
                        color: AppColors.primaryColor,
                        size: 28,
                      ),

                      // Icons row: link goes first
                      Row(
                        children: [
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.link,
                                color: Colors.white, size: 28),
                            onPressed: () => _openUrl(context), // ← Launch URL
                          ),

                          IconButton(
                            icon: const Icon(Icons.share,
                                color: Colors.white, size: 28),
                            onPressed: () async{


                              final text = 'Check out this snippet on SnipScholar:\nhttps://snipscholar.dev/snippet/$snippetId';

                              final RenderBox? box = context.findRenderObject() as RenderBox?;
                              if (box != null) {
                                await Share.share(
                                  text,
                                  subject: 'SnipScholar Snippet',
                                  sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
                                );
                              } else {
                                // Fallback if box is null (e.g., share without a specific origin)
                                await Share.share(
                                  text,
                                  subject: 'SnipScholar Snippet',
                                );
                              }

                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(title,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 8),
                  Text(content,
                      maxLines: isExpanded ? 4 : 5,
                      overflow: TextOverflow.ellipsis,
                      style:
                          const TextStyle(fontSize: 14, color: Colors.white70)),
                  const Spacer(),
                  Center(
                    child: IconButton(
                      icon: Icon(
                        isExpanded ? Icons.arrow_upward : Icons.arrow_downward,
                        size: 30,
                        color: Colors.white,
                      ),
                      onPressed: () => context
                          .read<SnippetBloc>()
                          .add(ToggleSnippet(snippetId)),
                    ),
                  ),

                  const SizedBox(height: 10),
                  if (isExpanded)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(

                          onPressed: () {
                            context.read<ExplanationBloc>().add(ExplainContent(content));
                            Navigator.pushNamed(context, RouteNames.explainScreen);
                          },
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.teal,
                          ),
                          child: const Text("Explanation"),
                        ),
                        const SizedBox(width: 15),
                        ElevatedButton(
                          onPressed: () {
                            context.read<SummaryBloc>().add(SummarizeContent(content));
                            Navigator.pushNamed(
                              context,
                              RouteNames.summaryScreen,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.teal,
                          ),
                          child: const Text("Summarize"),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
